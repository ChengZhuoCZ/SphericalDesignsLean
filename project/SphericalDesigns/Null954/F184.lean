import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F184c(s:Bool):ℤ×ℤ:=if s then (0x2567575,0) else (-0x2dcd1d,0)
theorem F184n:∀s:Bool,bothAround (nullEnclosure s 4 (59)) (F184c s) = true:=by decide +kernel
theorem F184 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (59)-number (F184c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F184n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
