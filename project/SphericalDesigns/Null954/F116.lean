import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F116c(s:Bool):ℤ×ℤ:=if s then (0x35f7a07a1,0) else (0x962bb2b,0)
theorem F116n:∀s:Bool,bothAround (nullEnclosure s 4 (-9)) (F116c s) = true:=by decide +kernel
theorem F116 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-9)-number (F116c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F116n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
