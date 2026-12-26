import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F135c(s:Bool):ℤ×ℤ:=if s then (0x5bc688af3,0) else (-0x1ced836,0)
theorem F135n:∀s:Bool,bothAround (nullEnclosure s 4 (10)) (F135c s) = true:=by decide +kernel
theorem F135 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (10)-number (F135c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F135n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
