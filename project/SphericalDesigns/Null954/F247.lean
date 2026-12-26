import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F247c(s:Bool):ℤ×ℤ:=if s then (0x189,0) else (0x34,0)
theorem F247n:∀s:Bool,bothAround (nullEnclosure s 4 (122)) (F247c s) = true:=by decide +kernel
theorem F247 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (122)-number (F247c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F247n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
