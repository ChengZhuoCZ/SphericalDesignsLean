import SphericalDesigns.Direct954.WTDone
import SphericalDesigns.Direct954.RDone
import SphericalDesigns.Direct954.ExteriorAll
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open EndpointMatrix
noncomputable section
theorem checks (i:I250):residualOk i=true:=checked_row all_wt i (all_rok i)
theorem verified_integer_operator:
 ‖op Qm‖≤271/100 ∧ ‖1-op Qm*op Tm‖≤1/100:=quantitative checks
/-- All 250 true physical exterior Fourier modes, integer row norms, reciprocal condition.
An actual instance; no numeric or analytic premises. -/
theorem physical_truncated_inverse :
 ∃ R:(I250→ℝ)→L[ℝ](I250→ℝ),op Ttrue*R=1 ∧ R*op Ttrue=1 ∧ ‖R‖≤271/98:=
 true_truncation checks all_valid
#print axioms physical_truncated_inverse
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
