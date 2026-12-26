import SphericalDesigns.Box954.Tests
import SphericalDesigns.Joint954.P105
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954.Joint954
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem weight_105:((List.range 250).map (fun j=>(Kernel.Characteristic.Direct954.Joint954.dig (if j<125 then x105 else y105) (j%125)).natAbs)).sum=(wnum[105]!).toNat:=by decide +kernel
theorem pos_105:0≤wnum[105]!:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
