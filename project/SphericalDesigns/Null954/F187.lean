import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F187c(s:Bool):ℤ×ℤ:=if s then (0x49bdc0,0) else (-0x106dbd,0)
theorem F187n:∀s:Bool,bothAround (nullEnclosure s 4 (62)) (F187c s) = true:=by decide +kernel
theorem F187 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (62)-number (F187c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F187n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
