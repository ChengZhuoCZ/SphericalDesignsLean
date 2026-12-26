import SphericalDesigns.WindMasks.Trees
import SphericalDesigns.WindMasks.NumsZ
namespace SphericalDesigns.Mask.Coefficients
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem bound_tz (x:ℝ):eval x tz=eval x ints_z :=Formula.compiled (B:=2^1800) ez ints_z (by decide) (by decide +kernel) (by decide +kernel) x
#print axioms bound_tz
end SphericalDesigns.Mask.Coefficients
