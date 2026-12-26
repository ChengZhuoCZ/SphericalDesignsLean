import SphericalDesigns.Bridge.Base

/-! Exact degree-by-degree power identity, including the unequal split. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts SphericalDesigns.Polar SphericalDesigns.Mask.Tail Latitude
noncomputable section
set_option maxHeartbeats 1800000
variable {L n j b : ℕ} {i : Fin 26} {X Y : ℕ → ℝ} {w : Motion.space L n i}

lemma mass_pos (g : Grid L n i) (jn : j < n) : 0 < mass L n i j := by
  have h := g.sizes jn
  have e := split_sum L n i j
  by_cases z : levelN n j = 0
  · have := h.1 z;omega
  · have := h.2 z;omega

lemma polynomial (d m q p : ℕ) (x y : ℝ) (b : ℕ)
    (split : q+p = m) (first : q = if d = 0 then m else (m+1)/2) :
    ordinary d m x y b + extra d m x y b =
      ((q:ℝ)*plusOffset d m x y^b+(p:ℝ)*minusOffset d m x y^b)/b.factorial -
      m*originLinear b (z m x) (varianceInput d m x y) := by
  unfold ordinary extra plusOffset minusOffset rawMoment
  have h : (q:ℝ)+p = m := by exact_mod_cast split
  by_cases single : d = 0
  · subst d
    simp only [uneven,ne_eq,not_true_eq_false,false_and,if_false,half_zero,neg_zero,add_zero,sub_zero]
    rw [←h]
    ring
  rw [if_neg single] at first
  by_cases odd : uneven d m
  · have o := odd.2
    have a : 2*(q:ℝ) = m+1 := by exact_mod_cast (show 2*q=m+1 by omega)
    have e : (q:ℝ) = (m+1:ℝ)/2 := by linarith only [a]
    have f : (p:ℝ) = (m-1:ℝ)/2 := by linarith only [a,h]
    rw [if_pos odd,if_pos odd,if_pos odd,oddDiff,e,f]
    ring
  · have e : (q:ℝ) = (p:ℝ) :=
      by exact_mod_cast (show q=p by have : ¬m%2=1 := fun z => odd ⟨single,z⟩;omega)
    rw [if_neg odd,if_neg odd,if_neg odd,←h,e]
    ring

def linearAt (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (j b : ℕ) :=
  let m := mass L n i j
  (m:ℝ)*originLinear b (z m (X j)) (varianceInput (levelN n j) m (X j) (Y j))

def displacement (X Y : ℕ → ℝ) (w : Motion.space L n i) (a : Vertex L n i) :=
  Motion.offset L n i X Y (first a.2) a.1.val + Motion.drift X Y w a

lemma before (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (j b : ℕ) :
    base L n i X Y j b =
      (∑ a : Group L n i j, Motion.offset L n i X Y (first a) j ^ b) / b.factorial -
      linearAt L n i X Y j b := by
  rw [base,polynomial _ _ _ _ _ _ b (split_sum L n i j) rfl,Fintype.sum_sum_type]
  simp only [Motion.offset,first,Sum.elim_inl,Sum.elim_inr,if_true,Bool.false_eq_true,if_false,
    sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,linearAt]

theorem coefficient (X Y : ℕ → ℝ) (w : Motion.space L n i) (j : Fin n) (b : ℕ) :
    source X Y w j b =
      (∑ a : Group L n i j, displacement X Y w ⟨j,a⟩ ^ b) / b.factorial -
      linearAt L n i X Y j b := by
  rw [source,before,Motion.variation]
  simp only [displacement,sum_sub_distrib]
  ring

theorem source_zero (X Y : ℕ → ℝ) (w : Motion.space L n i) (j : Fin n) :
    source X Y w j 0 = 0 := by
  rw [coefficient]
  simp only [pow_zero,sum_const,card_univ,Counts.Group,Fintype.card_sum,Fintype.card_fin,split_sum,
    nsmul_eq_mul,mul_one,Nat.factorial_zero,Nat.cast_one,div_one,linearAt]
  norm_num [originLinear]

theorem low_zero (g : Grid L n i) (B : InCells i n X Y) (jn : j < n) (hb : b < 3) :
    base L n i X Y j b = 0 := by
  let d := levelN n j
  let m := mass L n i j
  have e : extra d m (X j) (Y j) b = 0 := by
    unfold extra
    split
    · next o =>
      obtain ⟨l,_,_⟩ := g.at40 B jn (g.uneven_location jn o).2
      obtain ⟨a,_,_,z⟩ := odd_scale l
      exact div_eq_zero_iff.mpr (Or.inl (odd_zero_low ⟨b,hb⟩ (by linarith) a z _ _))
    · rfl
  rw [base,e,add_zero,ordinary]
  suffices h : ∀ (x v s : ℝ), s^2 = 1/4 + 2*v - x^2 →
      rawMoment b x s = originLinear b x v by
    rw [h _ _ _ (g.centered_bounds B jn).2,sub_self,mul_zero]
  intro x v s hs
  interval_cases b <;> norm_num [rawMoment,originLinear,Nat.factorial,Even] <;> first | ring1 | nlinarith only [hs]

end
end SphericalDesigns.Construction.Bridge

