import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F236c(s:Bool):ℤ×ℤ:=if s then (-0x477,0) else (-0xca,0)
theorem F236n:∀s:Bool,bothAround (nullEnclosure s 4 (111)) (F236c s) = true:=by decide +kernel
theorem F236 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (111)-number (F236c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F236n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
