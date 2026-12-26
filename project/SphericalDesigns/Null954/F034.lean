import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F034c(s:Bool):ℤ×ℤ:=if s then (0x18e4,0) else (0x17c,0)
theorem F034n:∀s:Bool,bothAround (nullEnclosure s 4 (-91)) (F034c s) = true:=by decide +kernel
theorem F034 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-91)-number (F034c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F034n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
