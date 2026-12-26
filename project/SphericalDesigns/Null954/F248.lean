import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F248c(s:Bool):ℤ×ℤ:=if s then (0x289,0) else (0x22,0)
theorem F248n:∀s:Bool,bothAround (nullEnclosure s 4 (123)) (F248c s) = true:=by decide +kernel
theorem F248 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (123)-number (F248c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F248n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
