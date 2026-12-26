import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F209c(s:Bool):ℤ×ℤ:=if s then (0x37096,0) else (-0x3045,0)
theorem F209n:∀s:Bool,bothAround (nullEnclosure s 4 (84)) (F209c s) = true:=by decide +kernel
theorem F209 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (84)-number (F209c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F209n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
