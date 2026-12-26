import SphericalDesigns.ExactC313Left.Scales
import SphericalDesigns.ExactC313Left.Input
import SphericalDesigns.ExactC313.Input
namespace SphericalDesigns.ExactC313Left
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem centerCol11 : List.zipWith roundOne scales (ExactC313.col 11)=col 11 := by decide
end SphericalDesigns.ExactC313Left
