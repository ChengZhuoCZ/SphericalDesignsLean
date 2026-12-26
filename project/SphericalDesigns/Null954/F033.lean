import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F033c(s:Bool):ℤ×ℤ:=if s then (0x1025,0) else (0x170,0)
theorem F033n:∀s:Bool,bothAround (nullEnclosure s 4 (-92)) (F033c s) = true:=by decide +kernel
theorem F033 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-92)-number (F033c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F033n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
