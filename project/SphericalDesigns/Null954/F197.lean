import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F197c(s:Bool):ℤ×ℤ:=if s then (-0x20ad45,0) else (0x1fd00,0)
theorem F197n:∀s:Bool,bothAround (nullEnclosure s 4 (72)) (F197c s) = true:=by decide +kernel
theorem F197 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (72)-number (F197c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F197n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
