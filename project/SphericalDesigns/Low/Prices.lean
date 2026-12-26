import SphericalDesigns.Low.Copies
import SphericalDesigns.Counts.HighFrame
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-! Population and weight bounds at the two starting indices. -/
namespace SphericalDesigns.Construction.Low
open Real Set Transition SphericalDesigns.Mask.Tail Window SphericalDesigns.Wind Staggered
noncomputable section
set_option maxHeartbeats 1000000

def index (m : ℕ) : Fin 4 :=
  if m ≤ 10 then 0 else if m ≤ 66 then 1 else if m ≤ 190 then 2 else 3

lemma index_low (m : ℕ) : (index m).val < 3 ↔ m ≤ 190 := by
  unfold index
  split_ifs <;> norm_num <;> omega

def minY (i : Fin 4) : ℝ := if i.val < 3 then 655 else 1272
def minW (i : Fin 4) : ℝ := if i.val < 3 then 605 else 954

variable {m L n j : ℕ} {i : Fin 4} {q p : ℕ → ℕ} {a b : ℕ → ℝ}

lemma centers (k : keptAt i n j) (hl : 5929/1000 ≤ mesh L (2*n+1)) :
    minY i ≤ centerAt L (2*n+1) j ∧ centerAt L (2*n+1) j ≤ π*L-minY i := by
  have u := le_min_iff.mp k.2
  have lo : (start i:ℝ) ≤ j := by exact_mod_cast u.1
  have hi : (j:ℝ) + start i + 1 ≤ n := by
    exact_mod_cast (show j + start i + 1 ≤ n by have := k.1; omega)
  let h := mesh L (2*n+1)
  have hp : 0 ≤ h := by dsimp [h]; linarith only [hl]
  have mid : (n+1/2:ℝ)*h = π*L := by dsimp [h,mesh,Tperiod]; push_cast; field_simp
  have min : minY i ≤ h*((start i:ℝ)+3/4) := by
    change 5929/1000 ≤ h at hl
    unfold minY start
    split <;> push_cast <;> linarith only [hl]
  rw [Counts.center_eq,←mid]
  constructor <;> linarith only [min,mul_le_mul_of_nonneg_left lo hp,mul_le_mul_of_nonneg_left hi hp]

lemma fixed_sin (i : Fin 4) : minW i ≤ 1000*sin (minY i/1000) := by
  unfold minW minY
  split
  · linarith only [Geom.sin_after_cubic (by norm_num : (0:ℝ) ≤ 655/1000)]
  · rw [← cos_pi_div_two_sub]
    have d : |π/2-1272/1000| ≤ (3/10:ℝ) := by
      rw [abs_le]
      constructor <;> linarith only [pi_gt_three,pi_lt_d6]
    have e := pow_le_pow_left₀ (abs_nonneg _) d 2
    rw [sq_abs] at e
    linarith only [e,one_sub_sq_div_two_le_cos (x:=π/2-1272/1000)]

lemma weight_min (k : keptAt i n j) (hl : 5929/1000 ≤ mesh L (2*n+1))
    (large : 1000 ≤ L) : minW i ≤ centerWeight L n j := by
  have l : 1000 ≤ (L:ℝ) := by exact_mod_cast large
  have lp : 0 < (L:ℝ) := by linarith
  have p : 0 < minY i := by unfold minY; split <;> norm_num
  have small : minY i/1000 ≤ 97/50 := by unfold minY; split <;> norm_num
  have pos := div_pos p lp
  have lt : minY i/L ≤ minY i/1000 := div_le_div_of_nonneg_left p.le (by norm_num) l
  have dec := decreasing_sinc ⟨pos,lt.trans small⟩ ⟨by positivity,small⟩ lt
  rw [sinc_of_ne_zero pos.ne',sinc_of_ne_zero (by positivity : minY i/1000 ≠ 0)] at dec
  have w : 1000*sin (minY i/1000) ≤ L*sin (minY i/L) := by
    field_simp at dec
    linarith only [dec]
  have a := centers k hl
  exact (fixed_sin i).trans (w.trans (reflected_weight lp p.le a.1 a.2))

lemma price (k : keptAt (index m) n j) (low : m < 310) (large : 1000 ≤ L)
    (hl : 5929/1000 ≤ mesh L (2*n+1)) (hu : mesh L (2*n+1) ≤ 5941/1000)
    (C : RingCounts L n q p) : 100*m ≤ 22*q j := by
  have w := weight_min k hl large
  have u : 310/(6/5) ≤ centerWeight L n j := by
    unfold minW at w
    split at w <;> linarith only [w]
  have h := (C.large_center (by omega) hl (by linarith only [hu]) k.1 u).2.2.1
  have main : 100*(m:ℝ) ≤ 22*q j := by
    unfold minW at w
    split at w
    · next e =>
      have md : (m:ℝ) ≤ 190 := by exact_mod_cast (index_low m).mp e
      linarith only [h,w,md]
    · have md : (m:ℝ) ≤ 309 := by exact_mod_cast (show m ≤ 309 by omega)
      linarith only [h,w,md]
  exact_mod_cast main

lemma factor_window (k : keptAt i n j) (large : 1000 ≤ L)
    (hl : 5929/1000 ≤ mesh L (2*n+1)) (hu : mesh L (2*n+1) ≤ 5941/1000)
    (C : RingCounts L n q p) (wide : border i ≤ π*L-border i)
    {y : ℝ} (shift : |y-centerAt L (2*n+1) j| ≤ 3/5) :
    98/100 * mesh L (2*n+1) * weightedWindow L (border i) y ≤ 4*q j := by
  have p : 0 < (L:ℝ) := by exact_mod_cast (show 0 < L by omega)
  have k0 := mid_interior (keep45 k) (by linarith only [hl] : 592/100 ≤ mesh L (2*n+1))
  have dy := abs_le.mp shift
  have up := integrated_weight_outer (y:=y) p (border_nonneg i) (wide.trans (sub_le_self _ (border_nonneg i)))
    (by linarith only [k0.1,dy.1]) (by linarith only [k0.2,dy.2])
  have diff := SphericalDesigns.Mask.Sample.true_angle p y (centerAt L (2*n+1) j)
  change |PolarSampling.weight L y - centerWeight L n j| ≤ _ at diff
  change _ < PolarSampling.weight L y+1/1000 at up
  have lo : 310/(6/5) ≤ centerWeight L n j := by
    have w := weight_min k hl large
    unfold minW at w
    split at w <;> linarith only [w]
  have c := (C.large_center (by omega) hl (by linarith only [hu]) k.1 lo).2.2.2.1
  have rest : 98/100 * weightedWindow L (border i) y ≤ 997/1000 * centerWeight L n j := by
    linarith only [up,(abs_le.mp (diff.trans shift)).2,lo]
  linarith only [c,mul_le_mul_of_nonneg_left rest (show 0 ≤ mesh L (2*n+1) by linarith only [hl])]

end
end SphericalDesigns.Construction.Low
