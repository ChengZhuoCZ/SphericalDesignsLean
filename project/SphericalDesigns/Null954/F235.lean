import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F235c(s:Bool):ℤ×ℤ:=if s then (0x108,0) else (-0x10e,0)
theorem F235n:∀s:Bool,bothAround (nullEnclosure s 4 (110)) (F235c s) = true:=by decide +kernel
theorem F235 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (110)-number (F235c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F235n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
