import SphericalDesigns.WindMasks.Trees
import SphericalDesigns.WindMasks.NumsWr
namespace SphericalDesigns.Mask.Coefficients
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem bound_twr (x:ℝ):eval x twr=eval x ints_wr :=Formula.compiled (B:=2^1800) ewr ints_wr (by decide) (by decide +kernel) (by decide +kernel) x
#print axioms bound_twr
end SphericalDesigns.Mask.Coefficients
