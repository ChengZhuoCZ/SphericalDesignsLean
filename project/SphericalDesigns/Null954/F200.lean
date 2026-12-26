import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F200c(s:Bool):ℤ×ℤ:=if s then (-0x57586,0) else (0x10b47,0)
theorem F200n:∀s:Bool,bothAround (nullEnclosure s 4 (75)) (F200c s) = true:=by decide +kernel
theorem F200 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (75)-number (F200c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F200n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
