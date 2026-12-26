import SphericalDesigns.WindMasks.Trees
import SphericalDesigns.WindMasks.NumsB
namespace SphericalDesigns.Mask.Coefficients
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem bound_tb (x:ℝ):eval x tb=eval x ints_b :=Formula.compiled (B:=2^1800) eb ints_b (by decide) (by decide +kernel) (by decide +kernel) x
#print axioms bound_tb
end SphericalDesigns.Mask.Coefficients
