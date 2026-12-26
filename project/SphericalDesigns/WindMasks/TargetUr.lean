import SphericalDesigns.WindMasks.Trees
import SphericalDesigns.WindMasks.NumsUr
namespace SphericalDesigns.Mask.Coefficients
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem bound_tur (x:ℝ):eval x tur=eval x ints_ur :=Formula.compiled (B:=2^1800) eur ints_ur (by decide) (by decide +kernel) (by decide +kernel) x
#print axioms bound_tur
end SphericalDesigns.Mask.Coefficients
