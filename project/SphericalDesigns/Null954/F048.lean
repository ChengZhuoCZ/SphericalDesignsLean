import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F048c(s:Bool):ℤ×ℤ:=if s then (-0xe4e4,0) else (-0x428,0)
theorem F048n:∀s:Bool,bothAround (nullEnclosure s 4 (-77)) (F048c s) = true:=by decide +kernel
theorem F048 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-77)-number (F048c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F048n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
