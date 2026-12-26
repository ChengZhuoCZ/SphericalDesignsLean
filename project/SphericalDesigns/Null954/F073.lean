import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F073c(s:Bool):ℤ×ℤ:=if s then (-0x537288,0) else (-0x1afc8,0)
theorem F073n:∀s:Bool,bothAround (nullEnclosure s 4 (-52)) (F073c s) = true:=by decide +kernel
theorem F073 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-52)-number (F073c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F073n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
