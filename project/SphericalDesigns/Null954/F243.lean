import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F243c(s:Bool):ℤ×ℤ:=if s then (-0x600,0) else (0x60,0)
theorem F243n:∀s:Bool,bothAround (nullEnclosure s 4 (118)) (F243c s) = true:=by decide +kernel
theorem F243 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (118)-number (F243c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F243n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
