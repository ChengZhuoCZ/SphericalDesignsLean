import SphericalDesigns.Joint954.Flat
import SphericalDesigns.Joint954.Words
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem cells14:∀c:Bool, bank c 14< (2^104:Nat)^125 ∧ ∀i:Fin 125, (cf c 14 i.val).natAbs≤2^42 ∧ cf c 14 i.val=dig (bank c 14) i.val:=by decide +kernel
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
