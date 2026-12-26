import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F154c(s:Bool):ℤ×ℤ:=if s then (0x284ec9f25,0) else (-0x8da06da,0)
theorem F154n:∀s:Bool,bothAround (nullEnclosure s 4 (29)) (F154c s) = true:=by decide +kernel
theorem F154 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (29)-number (F154c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F154n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
