import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.InnerProductSpace.Basic

open scoped BigOperators
namespace SphericalDesigns

/-- The exact finite sum in the degree-uniform second-derivative bound (main p.38).
Using an identity avoids hiding any asymptotic approximation. The zero contribution
is indexed by the shift l = i+1. -/
theorem scaled_hessian_sum_identity (t : Nat) :
    2 * (∑ i ∈ Finset.range t, (2*(i+1:ℝ)+1) * (3*(i+1)*(i+2)-2)) =
      (((t:ℝ)+1)^2 - 1) * (3*((t:ℝ)+1)^2-4) := by
  induction t with
  | zero => norm_num
  | succ t ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    push_cast
    ring

theorem scaled_hessian_sum_bound (t : Nat) :
    (∑ i ∈ Finset.range t, (2*(i+1:ℝ)+1) * (3*(i+1)*(i+2)-2)) /
      (8*((t:ℝ)+1)^4) < 3/16 := by
  have h := scaled_hessian_sum_identity t
  have ht : (0:ℝ) ≤ t := by positivity
  apply (div_lt_iff₀ (by positivity)).mpr
  nlinarith [sq_nonneg (t:ℝ)]

/-- Main p.23 signed sample-square comparison, before replacing the squared error
by its Taylor and Cauchy--Schwarz estimate. In particular error *subtracts*
on either sign of W. Holds for real-valued samples. -/
theorem signed_square_lower (a e W ρ : ℝ) (hρ : 0 < ρ) :
    (W-ρ*|W|)*a^2 - (|W|/ρ-W)*e^2 ≤ W*(a+e)^2 := by
  rcases le_or_gt 0 W with hw | hw
  · rw [abs_of_nonneg hw]
    apply (mul_le_mul_left hρ).mp
    field_simp
    nlinarith [mul_nonneg hw (sq_nonneg (ρ*a+e))]
  · rw [abs_of_neg hw]
    apply (mul_le_mul_left hρ).mp
    field_simp
    nlinarith [mul_nonneg (le_of_lt (neg_pos.mpr hw)) (sq_nonneg (ρ*a-e))]

/-- Thus any *upper* error allowance can be substituted only with negative sign. -/
theorem signed_square_lower_of_budget (a e W ρ B : ℝ)
    (hρ : 0 < ρ) (hρ₁ : ρ ≤ 1) (hB : e^2 ≤ B) :
    (W-ρ*|W|)*a^2 - (|W|/ρ-W)*B ≤ W*(a+e)^2 := by
  have hp : 0 ≤ |W|/ρ-W := by
    apply sub_nonneg.mpr
    exact (le_abs_self W).trans ((le_div_iff₀ hρ).mpr <| by
      nlinarith [mul_nonneg (abs_nonneg W) (sub_nonneg.mpr hρ₁)])
  exact (sub_le_sub_left (mul_le_mul_of_nonneg_left hB hp) _).trans
    (signed_square_lower a e W ρ hρ)

/-- Actual margins in the Appendix-A Euclidean ball and singular-value tests. -/
theorem appendixA_motion_budget :
    (9:ℝ) * ((2:ℝ)⁻¹^32 + 16*401*(10:ℝ)⁻¹^16) < (10:ℝ)⁻¹^8 := by norm_num

theorem uniform_high_order_budget :
    (0.0017:ℝ) < 0.94*0.0021*(1-4*0.00000027) - 0.000009-0.00005-0.000003-0.000001 := by
  norm_num

/-- Independent rational enclosures for the uniform Brouwer radius bound, main pp.38–39. -/
theorem uniform_motion_margin :
    (0.034:ℝ) + (0.0001 + (Real.sqrt 3/8)*0.085^2)/Real.sqrt 0.0017 < 0.07437 := by
  have s3 : Real.sqrt 3 < (1.732051:ℝ) := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  have sd : (0.041231:ℝ) < Real.sqrt 0.0017 :=
    (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  have hd : 0 < Real.sqrt (0.0017:ℝ) := by positivity
  apply lt_sub_iff_add_lt'.mp
  apply (div_lt_iff₀ hd).mpr
  linarith

theorem appendixB_motion_margin :
    (0.033:ℝ) + Real.sqrt 3*0.067^2/(8*Real.sqrt 0.00084) < 0.067 := by
  have s3 : Real.sqrt 3 < (1.733:ℝ) := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  have sd : (0.02898:ℝ) < Real.sqrt 0.00084 :=
    (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  apply lt_sub_iff_add_lt'.mp
  apply (div_lt_iff₀ (by positivity)).mpr
  linarith

end SphericalDesigns
