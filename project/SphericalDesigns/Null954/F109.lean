import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F109c(s:Bool):ℤ×ℤ:=if s then (0x1eee5bd09,0) else (0x7ecd59d,0)
theorem F109n:∀s:Bool,bothAround (nullEnclosure s 4 (-16)) (F109c s) = true:=by decide +kernel
theorem F109 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-16)-number (F109c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F109n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
