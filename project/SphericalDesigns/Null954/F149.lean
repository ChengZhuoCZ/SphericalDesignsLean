import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F149c(s:Bool):ℤ×ℤ:=if s then (0x397314dee,0) else (-0x95c4758,0)
theorem F149n:∀s:Bool,bothAround (nullEnclosure s 4 (24)) (F149c s) = true:=by decide +kernel
theorem F149 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (24)-number (F149c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F149n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
