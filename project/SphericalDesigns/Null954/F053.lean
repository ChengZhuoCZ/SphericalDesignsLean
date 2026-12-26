import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F053c(s:Bool):ℤ×ℤ:=if s then (-0xe04,0) else (0x1742,0)
theorem F053n:∀s:Bool,bothAround (nullEnclosure s 4 (-72)) (F053c s) = true:=by decide +kernel
theorem F053 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-72)-number (F053c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F053n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
