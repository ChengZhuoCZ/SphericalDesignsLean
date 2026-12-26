import SphericalDesigns.Box954.Tests
import SphericalDesigns.Joint954.P063
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
open Kernel.Characteristic.Direct954.Joint954
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem weight_63:((List.range 250).map (fun j=>(Kernel.Characteristic.Direct954.Joint954.dig (if j<125 then x63 else y63) (j%125)).natAbs)).sum=(wnum[63]!).toNat:=by decide +kernel
theorem pos_63:0≤wnum[63]!:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Links
