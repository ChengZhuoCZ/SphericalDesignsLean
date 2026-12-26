import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F102c(s:Bool):ℤ×ℤ:=if s then (0xe10314e8,0) else (0x4f985d7,0)
theorem F102n:∀s:Bool,bothAround (nullEnclosure s 4 (-23)) (F102c s) = true:=by decide +kernel
theorem F102 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-23)-number (F102c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F102n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
