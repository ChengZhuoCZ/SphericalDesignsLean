import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F138c(s:Bool):ℤ×ℤ:=if s then (0x585049246,0) else (-0x45c6dce,0)
theorem F138n:∀s:Bool,bothAround (nullEnclosure s 4 (13)) (F138c s) = true:=by decide +kernel
theorem F138 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (13)-number (F138c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F138n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
