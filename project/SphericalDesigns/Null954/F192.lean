import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F192c(s:Bool):ℤ×ℤ:=if s then (-0x5b0b47,0) else (0xc9d2,0)
theorem F192n:∀s:Bool,bothAround (nullEnclosure s 4 (67)) (F192c s) = true:=by decide +kernel
theorem F192 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (67)-number (F192c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F192n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
