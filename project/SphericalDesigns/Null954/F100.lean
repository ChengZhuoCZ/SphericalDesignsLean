import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F100c(s:Bool):ℤ×ℤ:=if s then (0xaafcb6c1,0) else (0x4208576,0)
theorem F100n:∀s:Bool,bothAround (nullEnclosure s 4 (-25)) (F100c s) = true:=by decide +kernel
theorem F100 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-25)-number (F100c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F100n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
