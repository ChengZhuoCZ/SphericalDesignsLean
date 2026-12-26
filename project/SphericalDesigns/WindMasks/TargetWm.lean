import SphericalDesigns.WindMasks.Trees
import SphericalDesigns.WindMasks.NumsWm
namespace SphericalDesigns.Mask.Coefficients
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem bound_twm (x:ℝ):eval x twm=eval x ints_wm :=Formula.compiled (B:=2^1800) ewm ints_wm (by decide) (by decide +kernel) (by decide +kernel) x
#print axioms bound_twm
end SphericalDesigns.Mask.Coefficients
