import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F166c(s:Bool):ℤ×ℤ:=if s then (0xaafcb6c1,0) else (-0x4208576,0)
theorem F166n:∀s:Bool,bothAround (nullEnclosure s 4 (41)) (F166c s) = true:=by decide +kernel
theorem F166 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (41)-number (F166c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F166n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
