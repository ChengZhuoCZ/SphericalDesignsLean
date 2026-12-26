import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F061c(s:Bool):ℤ×ℤ:=if s then (0x6e80a,0) else (0x761,0)
theorem F061n:∀s:Bool,bothAround (nullEnclosure s 4 (-64)) (F061c s) = true:=by decide +kernel
theorem F061 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-64)-number (F061c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F061n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
