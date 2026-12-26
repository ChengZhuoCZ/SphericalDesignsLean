import SphericalDesigns.ExactC313Left.Scales
import SphericalDesigns.ExactC313Left.Input
import SphericalDesigns.ExactC313.Input
namespace SphericalDesigns.ExactC313Left
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem centerCol16 : List.zipWith roundOne scales (ExactC313.col 16)=col 16 := by decide
end SphericalDesigns.ExactC313Left
