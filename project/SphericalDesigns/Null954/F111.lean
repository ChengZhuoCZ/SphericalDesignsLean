import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F111c(s:Bool):ℤ×ℤ:=if s then (0x2511d29f1,0) else (0x8955ec1,0)
theorem F111n:∀s:Bool,bothAround (nullEnclosure s 4 (-14)) (F111c s) = true:=by decide +kernel
theorem F111 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-14)-number (F111c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F111n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
