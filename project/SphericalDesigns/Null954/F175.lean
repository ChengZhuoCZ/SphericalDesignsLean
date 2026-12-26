import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F175c(s:Bool):ℤ×ℤ:=if s then (0x22d25446,0) else (-0x1466098,0)
theorem F175n:∀s:Bool,bothAround (nullEnclosure s 4 (50)) (F175c s) = true:=by decide +kernel
theorem F175 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (50)-number (F175c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F175n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
