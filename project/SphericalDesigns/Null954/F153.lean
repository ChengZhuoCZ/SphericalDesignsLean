import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F153c(s:Bool):ℤ×ℤ:=if s then (0x2ba2fbba0,0) else (-0x91240f6,0)
theorem F153n:∀s:Bool,bothAround (nullEnclosure s 4 (28)) (F153c s) = true:=by decide +kernel
theorem F153 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (28)-number (F153c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F153n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
