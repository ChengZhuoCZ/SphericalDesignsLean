import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F027c(s:Bool):ℤ×ℤ:=if s then (-0xb86,0) else (0xa,0)
theorem F027n:∀s:Bool,bothAround (nullEnclosure s 4 (-98)) (F027c s) = true:=by decide +kernel
theorem F027 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-98)-number (F027c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F027n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
