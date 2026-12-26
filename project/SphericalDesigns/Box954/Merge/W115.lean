import SphericalDesigns.Box954.Tests
import SphericalDesigns.Joint954.P115
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954.Joint954
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem weight_115:((List.range 250).map (fun j=>(Kernel.Characteristic.Direct954.Joint954.dig (if j<125 then x115 else y115) (j%125)).natAbs)).sum=(wnum[115]!).toNat:=by decide +kernel
theorem pos_115:0≤wnum[115]!:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
