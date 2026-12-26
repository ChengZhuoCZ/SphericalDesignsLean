import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F094c(s:Bool):ℤ×ℤ:=if s then (0x3fd19553,0) else (0x203f4c6,0)
theorem F094n:∀s:Bool,bothAround (nullEnclosure s 4 (-31)) (F094c s) = true:=by decide +kernel
theorem F094 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-31)-number (F094c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F094n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
