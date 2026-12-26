import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F078c(s:Bool):ℤ×ℤ:=if s then (-0x5ab9e,0) else (0xa908e,0)
theorem F078n:∀s:Bool,bothAround (nullEnclosure s 4 (-47)) (F078c s) = true:=by decide +kernel
theorem F078 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-47)-number (F078c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F078n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
