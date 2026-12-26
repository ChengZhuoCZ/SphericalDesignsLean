import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F097c(s:Bool):ℤ×ℤ:=if s then (0x6bf6b092,0) else (0x2f9516f,0)
theorem F097n:∀s:Bool,bothAround (nullEnclosure s 4 (-28)) (F097c s) = true:=by decide +kernel
theorem F097 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-28)-number (F097c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F097n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
