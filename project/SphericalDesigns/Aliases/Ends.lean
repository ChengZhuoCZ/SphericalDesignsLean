import SphericalDesigns.Aliases.Pairing

/-! The leading frequencies at the two ends. The factor 2 is
the same one as in the definition of Dual.ring. -/
namespace SphericalDesigns.Construction.Aliases
open Real Finset Arc Low Orders SphericalDesigns.Polar SphericalDesigns.Mask.Tail
open Latitude.PhysicalMass954.BoxCert (anchorAngle)
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 24576

variable {L n j : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

def component (big : 1000 ≤ L) (y : OscRows (L-1)) (d : Fin 6) (s : Bool) :=
  let w := coeff y (Dual.pick big d)
  if s then imagPart L w else realPart L w

lemma populations_six (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (d : Fin 6) (s : Bool) :
    let j := site n s d
    count L n i j true = Dual.slot d + 1 ∧
    (count L n i j false = if d.val = 0 then 0 else Dual.slot d+1) := by
  have cap : d.val < 304 := by omega
  have hn := size_n g big
  have lev := ordinary_small hn (show d.val < 214 by omega) s
  have k : qLo d = Dual.slot d+1 ∧ qHi d = Dual.slot d+1 := by fin_cases d <;> decide +kernel
  obtain ⟨⟨a,b⟩,_,t⟩ := populations g hi big cap s
  have v := le_antisymm (b.trans_eq k.2) (k.1.symm.trans_le a)
  refine ⟨v,?_⟩
  split
  · next z =>
    exact ((g.sizes (site_lt (by omega : d.val < n) s)).1 (lev.trans z)).2
  · next z => exact (t z (by omega)).trans v

def sgn (s : Bool) : ℝ := if s then -1 else 1

lemma phase_end (hn : 528 ≤ n) (d : Fin 6) (s e : Bool) :
    phase (Dual.slot d+1) (anchorAngle (Dual.slot d+1) (shift n (site n s d) e)) =
      (if e then 1 else -1) * (if s then Complex.I else 1) := by
  have h : Counts.phaseA n (site n s d) = if s then 1/4 else 0 := by
    unfold Counts.phaseA site
    cases s <;> simp only [Bool.false_eq_true,if_false,if_true]
    · rw [if_pos (by omega)]
    · rw [if_neg (by omega)]
  have p := Nat.succ_pos (Dual.slot d)
  have a : phase (Dual.slot d+1) (anchorAngle (Dual.slot d+1) (Counts.phaseA n (site n s d))) =
      if s then Complex.I else 1 := by
    rw [h]
    cases s
    · exact at_zero p
    · exact at_quarter p
  cases e
  · simp only [shift,Counts.phaseB,Bool.false_eq_true,if_false,shifted p,a,neg_one_mul]
  · simp only [shift,if_true,a,one_mul]

lemma pair_site (big : 1000 ≤ L) (hn : 528 ≤ n) (d : Fin 6) (s e : Bool)
    (y : OscRows (L-1)) (a : ℝ) :
    ⟪y,principal (L-1) d (Dual.slot d+1) (a/L) (shift n (site n s d) e)⟫ =
      (if e then 1 else -1) * sgn s * 2 * Dual.potential d L (component big y d s) a := by
  have lp : (L:ℝ) ≠ 0 := by exact_mod_cast (by omega : L ≠ 0)
  refine (first_pair y (Dual.pick big d) (show d.val < 6 by omega) (a/L) (shift n (site n s d) e)).trans ?_
  have m : (Dual.pick big d).val = Dual.slot d := rfl
  simp only [m,phase_end hn,Dual.potential,channel,mul_sum]
  apply sum_congr rfl
  intro k _
  cases s <;> cases e <;>
    simp only [component,sgn,Low.realPart,Low.imagPart,Bool.false_eq_true,if_false,if_true,one_mul,
      neg_one_mul,mul_one,mul_neg,Complex.neg_re,Complex.mul_I_re] <;> field_simp <;> ring

def group (L n : ℕ) (i : Fin 26) (X Y : ℕ → ℝ) (j : ℕ) :=
  mainAt L n i X Y j true + mainAt L n i X Y j false

theorem paired (g : Counts.Grid L n i) (hi : i.val < 25) (big : 1000 ≤ L)
    (d : Fin 6) (s : Bool) (y : OscRows (L-1)) (X Y : ℕ → ℝ) :
    ⟪y,group L n i X Y (site n s d)⟫ =
      sgn s * Dual.ring L n i X Y d (component big y d s) s := by
  have h := size_n g big
  have lv : levelN n (site n s d) = d := ordinary_small h (by omega) s
  obtain ⟨t,u⟩ := populations_six g hi big d s
  simp only [group,mainAt,inner_add_right,lv,t,u,θ,Dual.ring,Dual.pair]
  by_cases l : d.val = 0
  · rw [if_pos l,if_pos l,inactive _ _ 0 _ _ (.inr rfl),inner_zero_right,pair_site big h]
    simp [mul_assoc]
  · rw [if_neg l,if_neg l,pair_site big h,pair_site big h]
    simp only [Bool.false_eq_true,if_false,if_true]
    ring

end
end SphericalDesigns.Construction.Aliases

