import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F234c(s:Bool):ℤ×ℤ:=if s then (0x803,0) else (-0x149,0)
theorem F234n:∀s:Bool,bothAround (nullEnclosure s 4 (109)) (F234c s) = true:=by decide +kernel
theorem F234 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (109)-number (F234c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F234n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
