import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F117c(s:Bool):ℤ×ℤ:=if s then (0x397314dee,0) else (0x95c4758,0)
theorem F117n:∀s:Bool,bothAround (nullEnclosure s 4 (-8)) (F117c s) = true:=by decide +kernel
theorem F117 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-8)-number (F117c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F117n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
