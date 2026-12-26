import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F183c(s:Bool):ℤ×ℤ:=if s then (0x3914439,0) else (-0x3ca998,0)
theorem F183n:∀s:Bool,bothAround (nullEnclosure s 4 (58)) (F183c s) = true:=by decide +kernel
theorem F183 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (58)-number (F183c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F183n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
