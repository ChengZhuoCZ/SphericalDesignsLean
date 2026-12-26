import SphericalDesigns.Box954.SixOrder

/-! After the high orders have been removed, the remaining tests for
L = 954 are lower bounds on orders 1 through 309 and the six single-order
dual inequalities. The weighted norm bound uses the verified column
limits and Cauchy–Schwarz. -/
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.High
open Real Finset SphericalDesigns.Polar Staggered Orders Initial.Lanes Transition
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 65536

def reserve (i : Fin 6) : ℝ := dualLimits i

lemma reserve_bound : √(∑ i, reserve i ^ 2) ≤ 34/1000 := by
  have nonneg : ∀ i : Fin 6, 0 ≤ dualLimits i := by decide +kernel
  have a := six_column_bound reserve (fun i => by
    have p : 0 ≤ reserve i := Rat.cast_nonneg.mpr (nonneg i)
    rw [abs_of_nonneg p]
    exact le_rfl)
  exact a.le.trans (by norm_num)

def Lower (q : chartCell) (m : Fin 953) : Prop :=
  ∀ y, 17/10000 * part y m ≤ score q y m

def Dual (q : chartCell) (i : Fin 6) : Prop :=
  ∀ y, modePair y (firstPart q) (key i) ≤ reserve i * √(score q y (key i))

variable {q : chartCell}

lemma all_lower (low : ∀ m, order m < 310 → Lower q m) (m : Fin 953) : Lower q m := by
  rcases lt_or_ge (order m) 310 with l|h
  · exact low m l
  · intro y
    exact (mul_le_mul_of_nonneg_right (by norm_num) (part_nonneg y m)).trans (high q y m h)

theorem actual_lower (low : ∀ m, order m < 310 → Lower q m) (y : OscRows 953) :
    17/10000*‖y‖^2 ≤ actualFrame q y := by
  refine le_trans ?_ (lower q y)
  rw [← parts,mul_sum]
  exact sum_le_sum fun i _ => all_lower low i y

lemma six_le (low : ∀ m, order m < 310 → Lower q m) (y : OscRows 953) :
    ∑ i, √(score q y (key i)) ^ 2 ≤ actualFrame q y := by
  have p (m : Fin 953) : 0 ≤ score q y m :=
    (mul_nonneg (by norm_num) (part_nonneg y m)).trans (all_lower low m y)
  simp only [sq_sqrt (p _)]
  rw [← sum_image (f:=score q y) key_inj.injOn]
  exact (sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun m _ _ => p m)).trans (lower q y)

theorem actual_dual (low : ∀ m, order m < 310 → Lower q m) (dual : ∀ i, Dual q i)
    (y : OscRows 953) : ⟪y,sixVector q⟫ ≤ 34/1000*√(actualFrame q y) := by
  rw [pair_six]
  refine (sum_le_sum fun i _ => dual i y).trans ?_
  refine (Real.sum_mul_le_sqrt_mul_sqrt _ _ _).trans ?_
  exact mul_le_mul reserve_bound (sqrt_le_sqrt (six_le low y)) (sqrt_nonneg _) (by norm_num)

theorem from_low (low : ∀ q m, order m < 310 → Lower q m)
    (dual : ∀ q i, Dual q i) : HasSquareDesign 953 :=
  from_six_actual (fun q => actual_lower (low q)) (fun q => actual_dual (low q) (dual q))

end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.High
