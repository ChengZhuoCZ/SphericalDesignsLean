import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F002c(s:Bool):ℤ×ℤ:=if s then (-0xa4,0) else (-0x9,0)
theorem F002n:∀s:Bool,bothAround (nullEnclosure s 4 (-123)) (F002c s) = true:=by decide +kernel
theorem F002 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-123)-number (F002c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F002n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
