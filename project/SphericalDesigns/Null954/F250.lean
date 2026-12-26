import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F250c(s:Bool):ℤ×ℤ:=if s then (0x34b,0) else (0x0,0)
theorem F250n:∀s:Bool,bothAround (nullEnclosure s 4 (125)) (F250c s) = true:=by decide +kernel
theorem F250 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (125)-number (F250c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F250n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
