import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F088c(s:Bool):ℤ×ℤ:=if s then (0x11205a77,0) else (0xbe5d05,0)
theorem F088n:∀s:Bool,bothAround (nullEnclosure s 4 (-37)) (F088c s) = true:=by decide +kernel
theorem F088 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-37)-number (F088c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F088n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
