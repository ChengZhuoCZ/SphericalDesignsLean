import SphericalDesigns.Box954.Tests
import SphericalDesigns.Joint954.P047
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954.Joint954
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem weight_47:((List.range 250).map (fun j=>(Kernel.Characteristic.Direct954.Joint954.dig (if j<125 then x47 else y47) (j%125)).natAbs)).sum=(wnum[47]!).toNat:=by decide +kernel
theorem pos_47:0≤wnum[47]!:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
