import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F068c(s:Bool):ℤ×ℤ:=if s then (-0x15b72d,0) else (-0x1b191,0)
theorem F068n:∀s:Bool,bothAround (nullEnclosure s 4 (-57)) (F068c s) = true:=by decide +kernel
theorem F068 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-57)-number (F068c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F068n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
