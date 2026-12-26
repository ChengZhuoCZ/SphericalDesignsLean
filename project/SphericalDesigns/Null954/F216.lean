import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F216c(s:Bool):ℤ×ℤ:=if s then (-0xee89,0) else (-0x35d,0)
theorem F216n:∀s:Bool,bothAround (nullEnclosure s 4 (91)) (F216c s) = true:=by decide +kernel
theorem F216 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (91)-number (F216c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F216n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
