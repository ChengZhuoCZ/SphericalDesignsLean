import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F091c(s:Bool):ℤ×ℤ:=if s then (0x22d25446,0) else (0x1466098,0)
theorem F091n:∀s:Bool,bothAround (nullEnclosure s 4 (-34)) (F091c s) = true:=by decide +kernel
theorem F091 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-34)-number (F091c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F091n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
