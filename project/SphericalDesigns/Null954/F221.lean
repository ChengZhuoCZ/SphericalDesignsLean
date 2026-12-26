import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F221c(s:Bool):ℤ×ℤ:=if s then (-0x734d,0) else (0x737,0)
theorem F221n:∀s:Bool,bothAround (nullEnclosure s 4 (96)) (F221c s) = true:=by decide +kernel
theorem F221 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (96)-number (F221c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F221n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
