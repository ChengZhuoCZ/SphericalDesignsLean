import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F131c(s:Bool):ℤ×ℤ:=if s then (0x5bc688af3,0) else (0x1ced836,0)
theorem F131n:∀s:Bool,bothAround (nullEnclosure s 4 (6)) (F131c s) = true:=by decide +kernel
theorem F131 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (6)-number (F131c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F131n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
