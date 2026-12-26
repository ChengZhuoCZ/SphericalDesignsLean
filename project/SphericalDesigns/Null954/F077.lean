import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F077c(s:Bool):ℤ×ℤ:=if s then (-0x36b484,0) else (0x62845,0)
theorem F077n:∀s:Bool,bothAround (nullEnclosure s 4 (-48)) (F077c s) = true:=by decide +kernel
theorem F077 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-48)-number (F077c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F077n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
