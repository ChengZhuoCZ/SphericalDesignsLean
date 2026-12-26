import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F099c(s:Bool):ℤ×ℤ:=if s then (0x93acba43,0) else (0x3b95a45,0)
theorem F099n:∀s:Bool,bothAround (nullEnclosure s 4 (-26)) (F099c s) = true:=by decide +kernel
theorem F099 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-26)-number (F099c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F099n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
