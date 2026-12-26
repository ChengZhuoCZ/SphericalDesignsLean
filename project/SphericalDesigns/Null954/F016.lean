import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F016c(s:Bool):ℤ×ℤ:=if s then (0x34b,0) else (0x0,0)
theorem F016n:∀s:Bool,bothAround (nullEnclosure s 4 (-109)) (F016c s) = true:=by decide +kernel
theorem F016 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-109)-number (F016c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F016n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
