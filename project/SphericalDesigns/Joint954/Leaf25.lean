import SphericalDesigns.Joint954.Flat
import SphericalDesigns.Terms954.H25
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open Wide.Terms954
theorem leaf25 : ∀j:Fin 1,∀s:Bool,∀n:Fin 15, v25 j.val s n=(cf s n.val (250+j.val),0):=by decide +kernel
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
