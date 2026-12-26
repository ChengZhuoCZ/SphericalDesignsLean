import SphericalDesigns.WindMasks.Trees
import SphericalDesigns.WindMasks.NumsNeg
namespace SphericalDesigns.Mask.Coefficients
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem bound_tneg (x:ℝ):eval x tneg=eval x ints_neg :=Formula.compiled (B:=2^1800) eneg ints_neg (by decide) (by decide +kernel) (by decide +kernel) x
#print axioms bound_tneg
end SphericalDesigns.Mask.Coefficients
