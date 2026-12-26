import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F067c(s:Bool):ℤ×ℤ:=if s then (-0xc9db4,0) else (-0x15e2a,0)
theorem F067n:∀s:Bool,bothAround (nullEnclosure s 4 (-58)) (F067c s) = true:=by decide +kernel
theorem F067 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-58)-number (F067c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F067n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
