import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F022c(s:Bool):ℤ×ℤ:=if s then (-0x3c7,0) else (-0x5e,0)
theorem F022n:∀s:Bool,bothAround (nullEnclosure s 4 (-103)) (F022c s) = true:=by decide +kernel
theorem F022 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-103)-number (F022c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F022n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
