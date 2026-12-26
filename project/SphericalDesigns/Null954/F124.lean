import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F124c(s:Bool):ℤ×ℤ:=if s then (0x4faaae8dd,0) else (0x721e44c,0)
theorem F124n:∀s:Bool,bothAround (nullEnclosure s 4 (-1)) (F124c s) = true:=by decide +kernel
theorem F124 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-1)-number (F124c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F124n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
