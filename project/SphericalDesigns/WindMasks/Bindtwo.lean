import SphericalDesigns.WindMasks.FastProfile
import SphericalDesigns.WindMasks.Coefficients
namespace SphericalDesigns.Mask.Coefficients
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem bound_two(x:ℝ):eval x mtwo=8^ctwo.length*src 0 x ctwo:=word_binding (B:=2^720) (by decide) (by decide +kernel) (by decide +kernel) x
#print axioms bound_two
end SphericalDesigns.Mask.Coefficients
