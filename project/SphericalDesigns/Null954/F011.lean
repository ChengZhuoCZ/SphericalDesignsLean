import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F011c(s:Bool):ℤ×ℤ:=if s then (0xe9,0) else (0x1c,0)
theorem F011n:∀s:Bool,bothAround (nullEnclosure s 4 (-114)) (F011c s) = true:=by decide +kernel
theorem F011 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-114)-number (F011c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F011n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
