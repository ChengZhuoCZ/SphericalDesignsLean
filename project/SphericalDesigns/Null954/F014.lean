import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F014c(s:Bool):ℤ×ℤ:=if s then (0x2c3,0) else (0x15,0)
theorem F014n:∀s:Bool,bothAround (nullEnclosure s 4 (-111)) (F014c s) = true:=by decide +kernel
theorem F014 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-111)-number (F014c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F014n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
