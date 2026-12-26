import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F132c(s:Bool):ℤ×ℤ:=if s then (0x5c47bfafe,0) else (0xe89b66,0)
theorem F132n:∀s:Bool,bothAround (nullEnclosure s 4 (7)) (F132c s) = true:=by decide +kernel
theorem F132 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (7)-number (F132c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F132n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
