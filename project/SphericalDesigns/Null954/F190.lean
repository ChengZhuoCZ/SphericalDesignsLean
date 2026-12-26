import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F190c(s:Bool):ℤ×ℤ:=if s then (-0x513a0b,0) else (-0x2f20a,0)
theorem F190n:∀s:Bool,bothAround (nullEnclosure s 4 (65)) (F190c s) = true:=by decide +kernel
theorem F190 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (65)-number (F190c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F190n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
