import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F038c(s:Bool):ℤ×ℤ:=if s then (0x2f97,0) else (-0x1d,0)
theorem F038n:∀s:Bool,bothAround (nullEnclosure s 4 (-87)) (F038c s) = true:=by decide +kernel
theorem F038 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-87)-number (F038c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F038n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
