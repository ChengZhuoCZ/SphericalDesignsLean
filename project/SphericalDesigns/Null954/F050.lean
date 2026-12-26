import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F050c(s:Bool):ℤ×ℤ:=if s then (-0xee89,0) else (0x35d,0)
theorem F050n:∀s:Bool,bothAround (nullEnclosure s 4 (-75)) (F050c s) = true:=by decide +kernel
theorem F050 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-75)-number (F050c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F050n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
