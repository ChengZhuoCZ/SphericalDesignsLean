import SphericalDesigns.WindTail.Populations
import SphericalDesigns.TransitionGeometry

/-! Uniform integer populations, main proof p. 2. The extra row covers the
thin box needed to extend the construction to L = 954. The prefactor
903/8 is half the sum of j+3/4 over 0 ≤ j < 21. -/
namespace SphericalDesigns.Construction.Counts
open Real Finset SphericalDesigns.Mask.Tail SphericalDesigns.Wind
noncomputable section

def offset (i : Fin 26) : ℤ := if i.val = 25 then -1014 else -960 + 80*(i.val:ℤ)
def radius (i : Fin 26) : ℤ := if i.val = 25 then 2 else 40
def lower (i : Fin 26) : ℤ := 10586662 + 10 * (offset i - radius i)
def upper (i : Fin 26) : ℤ := 10586667 + 10 * (offset i + radius i)
def row (i : Fin 26) : List ℕ := Transition.Mass.originalMassRows[i.val]!
def fixed (i : Fin 26) (j : ℕ) : ℕ := (row i)[j]!
def capTotal (i : Fin 26) : ℕ := (row i).sum

def fits (L n : ℕ) (i : Fin 26) : Prop :=
  |((2*n+1:ℕ):ℝ)/L - (nominalRatio + (offset i:ℝ)/1000000)| ≤ (radius i:ℝ)/1000000

structure Grid (L n : ℕ) (i : Fin 26) : Prop where
  large : 950 ≤ L
  length : 502 ≤ n
  box : fits L n i

variable {i : Fin 26} {L n : ℕ}

theorem has_grid (L : ℕ) (hL : 950 ≤ L) :
    ∃ n i, Grid L n i ∧ 2*(n:ℤ)+1 = parityNear (nominalRatio*L) 1 ∧
      (1000 ≤ L → i.val < 25 ∧ 512 < n) := by
  by_cases big : 1000 ≤ L
  · obtain ⟨n,h,par,_,j,b⟩ := uniform_parameters L big
    let i : Fin 26 := ⟨j.val,by omega⟩
    refine ⟨n,i,⟨hL,by omega,?_⟩,par,fun _ => ⟨j.isLt,h⟩⟩
    simpa [fits,offset,radius,i,relativeBox,show j.val ≠ 25 by omega] using b
  obtain ⟨n,h,par,b⟩ := Transition.cover L hL (by omega)
  dsimp only at b
  split_ifs at b
  · refine ⟨n,25,⟨hL,h,?_⟩,par,fun k => (big k).elim⟩
    norm_num [fits,offset,radius,sub_eq_add_neg] at b ⊢
    exact b
  · obtain ⟨j,b⟩ := b
    let i : Fin 26 := ⟨j.val,by omega⟩
    refine ⟨n,i,⟨hL,h,?_⟩,par,fun k => (big k).elim⟩
    simpa [fits,offset,radius,i,relativeBox,show j.val ≠ 25 by omega] using b

set_option maxRecDepth 32768
set_option maxHeartbeats 1800000

theorem rows_checked : ∀ i : Fin 26,
    (row i).length = 21 ∧ fixed i 0 = 13 ∧ capTotal i % 2 = 1 ∧
    (∀ j : Fin 21, 0 < j.val → 26 ≤ fixed i j.val ∧ fixed i j.val ≤ 400 ∧ 2 ∣ fixed i j.val) ∧
    10576502 ≤ lower i ∧ lower i ≤ upper i ∧ upper i ≤ 10596667 ∧
    (5*(capTotal i:ℤ)+7)*8*(upper i)^2 ≤ 5*903*62831840^2 ∧
    903*62831860^2 ≤ ((capTotal i:ℤ)+4)*8*(lower i)^2 := by decide +kernel

lemma Grid.enclose (g : Grid L n i) :
    let a := ((2*n+1:ℕ):ℝ)/L
    10576502 ≤ (lower i:ℝ) ∧ (lower i:ℝ) ≤ a * 10^7 ∧ a * 10^7 ≤ upper i ∧
    (upper i:ℝ) ≤ 10596667 := by
  obtain ⟨_,_,_,_,l,_,u,_⟩ := rows_checked i
  have b := abs_le.mp g.box
  refine ⟨by exact_mod_cast l,?_,?_,by exact_mod_cast u⟩
  all_goals
    simp only [lower,upper]
    push_cast at b ⊢
    unfold nominalRatio at b
    linarith only [b.1,b.2,Real.pi_gt_d6,Real.pi_lt_d6]

lemma Grid.ratios (g : Grid L n i) : L < 2*n+1 ∧
    661/1250 ≤ ((2*n+1:ℕ):ℝ)/L/2 ∧ ((2*n+1:ℕ):ℝ)/L ≤ 1060/1000 := by
  obtain ⟨a,b,c,d⟩ := g.enclose
  have l := g.large
  have p : 0 < (L:ℝ) := by exact_mod_cast (show 0 < L by omega)
  have lt : 1 < ((2*n+1:ℕ):ℝ)/L := by linarith only [a,b]
  rw [lt_div_iff₀ p,one_mul] at lt
  exact ⟨by exact_mod_cast lt,by linarith only [a,b],by linarith only [c,d]⟩

lemma Grid.mesh_product (g : Grid L n i) :
    let h := mesh L (2*n+1)
    0 < h ∧ 62831840 ≤ h * (upper i:ℝ) ∧ h * (lower i:ℝ) ≤ 62831860 := by
  have l := g.large
  have p : 0 < (L:ℝ) := by exact_mod_cast (show 0 < L by omega)
  let M := 2*n+1
  have q : 0 < (M:ℝ) := by exact_mod_cast (show 0 < M by unfold M; omega)
  let h := mesh L M
  have hp : 0 < h := div_pos (mul_pos (mul_pos (by norm_num) pi_pos) p) q
  have e : h*((M:ℝ)/L*10^7) = 2*π*10^7 := by unfold h mesh Tperiod; field_simp
  obtain ⟨_,b,c,_⟩ := g.enclose
  refine ⟨hp,?_,?_⟩
  · exact le_trans (by rw [e]; linarith only [pi_gt_d6]) (mul_le_mul_of_nonneg_left c hp.le)
  · exact le_trans (mul_le_mul_of_nonneg_left b hp.le) (by rw [e]; linarith only [pi_lt_d6])

lemma Grid.spacing (g : Grid L n i) :
    5929/1000 ≤ mesh L (2*n+1) ∧ mesh L (2*n+1) ≤ 5941/1000 := by
  obtain ⟨hp,l,u⟩ := g.mesh_product
  obtain ⟨a,_,_,d⟩ := g.enclose
  exact ⟨by linarith only [l,mul_le_mul_of_nonneg_left d hp.le],
    by linarith only [u,mul_le_mul_of_nonneg_left a hp.le]⟩

lemma Grid.leading (g : Grid L n i) :
    let h := mesh L (2*n+1)
    (capTotal i:ℝ) + 7/5 ≤ (903/8)*h^2 ∧ (903/8)*h^2 ≤ (capTotal i:ℝ) + 4 := by
  obtain ⟨hp,l,u⟩ := g.mesh_product
  obtain ⟨_,_,_,_,a,b,_,c,d⟩ := rows_checked i
  have x : 0 < (lower i:ℝ) := by exact_mod_cast (show (0:ℤ) < lower i by omega)
  have y : 0 < (upper i:ℝ) := by exact_mod_cast (show (0:ℤ) < upper i by omega)
  have c' : (5*(capTotal i:ℝ)+7)*8*(upper i:ℝ)^2 ≤ 5*903*62831840^2 := by exact_mod_cast c
  have d' : (903:ℝ)*62831860^2 ≤ ((capTotal i:ℝ)+4)*8*(lower i:ℝ)^2 := by exact_mod_cast d
  constructor
  · apply le_of_mul_le_mul_right _ (sq_pos_of_pos y)
    linarith only [c',pow_le_pow_left₀ (by norm_num) l 2]
  · apply le_of_mul_le_mul_right _ (sq_pos_of_pos x)
    linarith only [d',pow_le_pow_left₀ (by positivity) u 2]

end
end SphericalDesigns.Construction.Counts
