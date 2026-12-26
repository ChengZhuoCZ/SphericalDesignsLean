import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F123c(s:Bool):ℤ×ℤ:=if s then (0x4ceaa5ca0,0) else (0x7ab9505,0)
theorem F123n:∀s:Bool,bothAround (nullEnclosure s 4 (-2)) (F123c s) = true:=by decide +kernel
theorem F123 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-2)-number (F123c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F123n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
