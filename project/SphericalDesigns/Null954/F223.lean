import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F223c(s:Bool):ℤ×ℤ:=if s then (-0x2451,0) else (0x5cd,0)
theorem F223n:∀s:Bool,bothAround (nullEnclosure s 4 (98)) (F223c s) = true:=by decide +kernel
theorem F223 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (98)-number (F223c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F223n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
