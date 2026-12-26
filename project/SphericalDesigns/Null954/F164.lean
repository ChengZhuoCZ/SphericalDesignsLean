import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F164c(s:Bool):ℤ×ℤ:=if s then (0xe10314e8,0) else (-0x4f985d7,0)
theorem F164n:∀s:Bool,bothAround (nullEnclosure s 4 (39)) (F164c s) = true:=by decide +kernel
theorem F164 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (39)-number (F164c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F164n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
