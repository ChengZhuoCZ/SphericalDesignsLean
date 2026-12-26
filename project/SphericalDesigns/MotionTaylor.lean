import SphericalDesigns.Bounds
import SphericalDesigns.FixedPoint
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.Deriv.Mul
open Set MeasureTheory Metric
open scoped Interval
namespace SphericalDesigns
noncomputable section

/-- Directional, vector-valued Taylor remainder on the actual time-one
geodesic. The factor 1/2 (not 1) is essential for the radii in the paper. -/
theorem unit_taylor_remainder {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f g h : ℝ → E) (B : ℝ)
    (h₁ : ∀ x, HasDerivAt f (g x) x) (h₂ : ∀ x, HasDerivAt g (h x) x)
    (bound : ∀ x ∈ Icc (0:ℝ) 1, ‖h x‖ ≤ B) :
    ‖f 1 - f 0 - g 0‖ ≤ B/2 := by
  have cg : Continuous g := continuous_iff_continuousAt.mpr fun x => (h₂ x).continuousAt
  have he : (∫ x : ℝ in 0..1, g x - g 0) = f 1 - f 0 - g 0 := by
    rw [intervalIntegral.integral_sub (cg.intervalIntegrable _ _) (continuous_const.intervalIntegrable _ _),
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => h₁ x) (cg.intervalIntegrable _ _)]
    simp
  rw [← he]
  have hbd := norm_image_sub_le_of_norm_deriv_le_segment' (a:=(0:ℝ)) (b:=1)
    (fun x _ => (h₂ x).hasDerivWithinAt) (fun x hx => bound x (Ico_subset_Icc_self hx))
  calc
    ‖∫ x : ℝ in 0..1, g x - g 0‖ ≤ ∫ x : ℝ in 0..1, B*x :=
      intervalIntegral.norm_integral_le_of_norm_le zero_le_one
        (Filter.Eventually.of_forall fun x hx => by simpa using hbd x ⟨hx.1.le,hx.2⟩)
        ((continuous_const.mul continuous_id).intervalIntegrable _ _)
    _ = B/2 := by rw [intervalIntegral.integral_const_mul,integral_id];ring

/-- Sum the pointwise motion remainders in an arbitrary real Banach
residual space. No factor depending on the number of nodes is introduced. -/
theorem cloud_taylor_remainder {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f g h : Fin n → ℝ → E) (v : Fin n → ℝ)
    (h₁ : ∀ i x, HasDerivAt (f i) (g i x) x) (h₂ : ∀ i x, HasDerivAt (g i) (h i x) x)
    (hbd : ∀ i x, x ∈ Icc (0:ℝ) 1 → ‖h i x‖ ≤ Real.sqrt 3/4*(v i)^2) :
    ‖(∑ i, f i 1) - (∑ i, f i 0) - (∑ i, g i 0)‖ ≤
      Real.sqrt 3/8*(∑ i, (v i)^2) := by
  rw [←Finset.sum_sub_distrib,←Finset.sum_sub_distrib]
  calc
    _ ≤ ∑ i, ‖f i 1 - f i 0 - g i 0‖ := norm_sum_le _ _
    _ ≤ ∑ i, Real.sqrt 3/4*(v i)^2/2 :=
      Finset.sum_le_sum fun i _ => unit_taylor_remainder (f i) (g i) (h i) _ (h₁ i) (h₂ i) (hbd i)
    _ = _ := by rw [Finset.mul_sum];apply Finset.sum_congr rfl;intro i _;ring

/-- Numerically explicit selfmap in the uniform tail: turn the residual,
initial normalized corrected residual, and norm of the inverse into the
motion-ball bound. -/
theorem uniform_selfmap {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    (T : F →L[ℝ] E) (base nonlinear : F)
    (h₁ : ‖T base‖ ≤ (0.034:ℝ)+0.0001/Real.sqrt 0.0017)
    (h₂ : ‖T‖ ≤ (Real.sqrt 0.0017)⁻¹)
    (h₃ : ‖nonlinear‖ ≤ Real.sqrt 3/8*0.085^2) :
    ‖-T (base+nonlinear)‖ < 0.085 := by
  rw [norm_neg,map_add]
  have hg := (T.le_opNorm nonlinear).trans (mul_le_mul h₂ h₃ (norm_nonneg _) (by positivity))
  have hm := uniform_motion_margin
  have eq' : (0.034:ℝ) + 0.0001/Real.sqrt 0.0017 + (Real.sqrt 0.0017)⁻¹*(Real.sqrt 3/8*0.085^2) =
       0.034+(0.0001+(Real.sqrt 3/8)*0.085^2)/Real.sqrt 0.0017 := by ring
  exact (norm_add_le _ _).trans_lt ((add_le_add h₁ hg).trans_lt (eq' ▸ lt_trans hm (by norm_num)))
end
end SphericalDesigns
