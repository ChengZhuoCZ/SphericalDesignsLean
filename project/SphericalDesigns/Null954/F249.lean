import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F249c(s:Bool):ℤ×ℤ:=if s then (0x31b,0) else (0x10,0)
theorem F249n:∀s:Bool,bothAround (nullEnclosure s 4 (124)) (F249c s) = true:=by decide +kernel
theorem F249 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (124)-number (F249c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F249n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
