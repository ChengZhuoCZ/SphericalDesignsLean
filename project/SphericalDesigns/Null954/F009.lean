import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F009c(s:Bool):ℤ×ℤ:=if s then (-0x39,0) else (0x14,0)
theorem F009n:∀s:Bool,bothAround (nullEnclosure s 4 (-116)) (F009c s) = true:=by decide +kernel
theorem F009 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-116)-number (F009c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F009n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
