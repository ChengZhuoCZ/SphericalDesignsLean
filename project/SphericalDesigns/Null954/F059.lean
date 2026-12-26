import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F059c(s:Bool):ℤ×ℤ:=if s then (0x59f3e,0) else (0x2a22,0)
theorem F059n:∀s:Bool,bothAround (nullEnclosure s 4 (-66)) (F059c s) = true:=by decide +kernel
theorem F059 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-66)-number (F059c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F059n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
