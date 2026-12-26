import SphericalDesigns.Direct954.Verified
import SphericalDesigns.Direct954.Truncation
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
open EndpointMatrix
noncomputable section
/-- Sup norm error of the *physical* 250 by 250 finite reflected-Hankel
operator and the dyadic table at L=954. Does not assume an FFT or interval table. -/
theorem finite_matrix_is_physical:‖op (realM tint (2^48))-op Ttrue‖≤500/2^48:=
 matrix_enclosure all_valid
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954
