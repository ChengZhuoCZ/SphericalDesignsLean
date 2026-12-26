import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F121c(s:Bool):ℤ×ℤ:=if s then (0x46e20c5c1,0) else (0x8881224,0)
theorem F121n:∀s:Bool,bothAround (nullEnclosure s 4 (-4)) (F121c s) = true:=by decide +kernel
theorem F121 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-4)-number (F121c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F121n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
