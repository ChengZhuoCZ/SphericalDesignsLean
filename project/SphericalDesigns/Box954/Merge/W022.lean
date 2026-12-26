import SphericalDesigns.Box954.Tests
import SphericalDesigns.Joint954.P022
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954.Joint954
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem weight_22:((List.range 250).map (fun j=>(Kernel.Characteristic.Direct954.Joint954.dig (if j<125 then x22 else y22) (j%125)).natAbs)).sum=(wnum[22]!).toNat:=by decide +kernel
theorem pos_22:0≤wnum[22]!:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
