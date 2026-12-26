import SphericalDesigns.Interval.LastBlock313Entries
import SphericalDesigns.ExactC313.Input
namespace SphericalDesigns.ExactC313
open SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem centerCol16 : (List.range 652).map (fun r=>center r 16)=col 16 :=by decide
end SphericalDesigns.ExactC313
