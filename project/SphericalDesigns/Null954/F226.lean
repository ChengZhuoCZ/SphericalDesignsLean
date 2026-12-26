import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F226c(s:Bool):ℤ×ℤ:=if s then (0x22e2,0) else (0x225,0)
theorem F226n:∀s:Bool,bothAround (nullEnclosure s 4 (101)) (F226c s) = true:=by decide +kernel
theorem F226 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (101)-number (F226c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F226n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
