import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F040c(s:Bool):ℤ×ℤ:=if s then (0x22e2,0) else (-0x225,0)
theorem F040n:∀s:Bool,bothAround (nullEnclosure s 4 (-85)) (F040c s) = true:=by decide +kernel
theorem F040 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-85)-number (F040c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F040n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
