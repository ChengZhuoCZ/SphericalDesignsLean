import SphericalDesigns.Box954.Tests
import SphericalDesigns.Joint954.P107
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954.Joint954
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem weight_107:((List.range 250).map (fun j=>(Kernel.Characteristic.Direct954.Joint954.dig (if j<125 then x107 else y107) (j%125)).natAbs)).sum=(wnum[107]!).toNat:=by decide +kernel
theorem pos_107:0≤wnum[107]!:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
