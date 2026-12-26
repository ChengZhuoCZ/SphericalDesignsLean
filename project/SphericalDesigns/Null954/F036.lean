import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F036c(s:Bool):ℤ×ℤ:=if s then (0x28e9,0) else (0x118,0)
theorem F036n:∀s:Bool,bothAround (nullEnclosure s 4 (-89)) (F036c s) = true:=by decide +kernel
theorem F036 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-89)-number (F036c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F036n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
