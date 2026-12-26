import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F178c(s:Bool):ℤ×ℤ:=if s then (0x11205a77,0) else (-0xbe5d05,0)
theorem F178n:∀s:Bool,bothAround (nullEnclosure s 4 (53)) (F178c s) = true:=by decide +kernel
theorem F178 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (53)-number (F178c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F178n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
