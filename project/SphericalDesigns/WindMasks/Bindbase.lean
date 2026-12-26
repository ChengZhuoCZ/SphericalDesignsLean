import SphericalDesigns.WindMasks.FastProfile
import SphericalDesigns.WindMasks.Coefficients
namespace SphericalDesigns.Mask.Coefficients
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem bound_base(x:ℝ):eval x mbase=8^cbase.length*src 0 x cbase:=word_binding (B:=2^720) (by decide) (by decide +kernel) (by decide +kernel) x
#print axioms bound_base
end SphericalDesigns.Mask.Coefficients
