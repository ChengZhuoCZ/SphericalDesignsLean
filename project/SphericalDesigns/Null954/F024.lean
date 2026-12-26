import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F024c(s:Bool):ℤ×ℤ:=if s then (-0x827,0) else (-0x58,0)
theorem F024n:∀s:Bool,bothAround (nullEnclosure s 4 (-101)) (F024c s) = true:=by decide +kernel
theorem F024 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-101)-number (F024c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F024n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
