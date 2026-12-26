import SphericalDesigns.Joint954.Flat
import SphericalDesigns.Terms954.H13
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open Wide.Terms954
theorem leaf13 : ∀j:Fin 10,∀s:Bool,∀n:Fin 15, v13 j.val s n=(cf s n.val (130+j.val),0):=by decide +kernel
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
