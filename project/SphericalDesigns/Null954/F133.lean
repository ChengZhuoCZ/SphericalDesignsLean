import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F133c(s:Bool):ℤ×ℤ:=if s then (0x5c72f79b5,0) else (0x0,0)
theorem F133n:∀s:Bool,bothAround (nullEnclosure s 4 (8)) (F133c s) = true:=by decide +kernel
theorem F133 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (8)-number (F133c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F133n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
