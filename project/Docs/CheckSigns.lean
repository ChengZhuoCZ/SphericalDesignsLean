import SphericalDesigns.SignedSamples
import SphericalDesigns.Dual.Margin

/-! Arithmetic checks for two logical distinctions in the manuscript.
These examples concern the use of scalar inequalities, independently
of the particular spherical test functions. -/
namespace SphericalDesigns.ManuscriptChecks
open Real

/-- The historical plus sign fails even with a single error component.
Here S=h₀=|D₀|=1 and q=0. The actual error has size exactly one. -/
theorem wrong_sign :
    ∃ W ρ a e : ℝ, W < 0 ∧ 0 < ρ ∧ ρ < 1 ∧ |e| ≤ 1 ∧
      W * (a+e)^2 < (W-ρ*|W|)*a^2 + (|W|/ρ-W)*(1/0.999) := by
  exact ⟨-1,1/2,0,1,by norm_num⟩

/-- A bound of 0.03395 for a single end, applied twice to separate
reserves, does not alone imply the proposed 0.034 for their sum.
The two reserves both equal one in this example. -/
theorem separate_reserves :
    ∃ c : ℝ, 0 < c ∧ c < 0.03395 ∧
      0.034*√(1+1) < c*√1 + c*√1 := by
  refine ⟨0.03394,by norm_num,by norm_num,?_⟩
  have h : √(1+1) ≤ (3:ℝ)/2 := by rw [sqrt_le_iff];norm_num
  rw [sqrt_one]
  linarith only [h]

#print axioms wrong_sign
#print axioms signed_taylor_sample_lower
#print axioms separate_reserves
#print axioms Construction.Dual.sum_root
#print axioms Construction.Dual.combined_radius
end SphericalDesigns.ManuscriptChecks
