import SphericalDesigns.Box954.Tests
import SphericalDesigns.Joint954.P028
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954.Joint954
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem weight_28:((List.range 250).map (fun j=>(Kernel.Characteristic.Direct954.Joint954.dig (if j<125 then x28 else y28) (j%125)).natAbs)).sum=(wnum[28]!).toNat:=by decide +kernel
theorem pos_28:0≤wnum[28]!:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
