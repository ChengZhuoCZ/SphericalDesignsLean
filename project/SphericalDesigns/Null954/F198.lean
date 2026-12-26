import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F198c(s:Bool):ℤ×ℤ:=if s then (-0x15b72d,0) else (0x1b191,0)
theorem F198n:∀s:Bool,bothAround (nullEnclosure s 4 (73)) (F198c s) = true:=by decide +kernel
theorem F198 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (73)-number (F198c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F198n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
