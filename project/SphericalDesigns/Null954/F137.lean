import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F137c(s:Bool):ℤ×ℤ:=if s then (0x59c839bb9,0) else (-0x38af547,0)
theorem F137n:∀s:Bool,bothAround (nullEnclosure s 4 (12)) (F137c s) = true:=by decide +kernel
theorem F137 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (12)-number (F137c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F137n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
