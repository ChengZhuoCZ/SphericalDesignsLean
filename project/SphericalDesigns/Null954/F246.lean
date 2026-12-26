import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F246c(s:Bool):ℤ×ℤ:=if s then (0x1d,0) else (0x46,0)
theorem F246n:∀s:Bool,bothAround (nullEnclosure s 4 (121)) (F246c s) = true:=by decide +kernel
theorem F246 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (121)-number (F246c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F246n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
