import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F146c(s:Bool):ℤ×ℤ:=if s then (0x43a75cd25,0) else (-0x8d9d1d9,0)
theorem F146n:∀s:Bool,bothAround (nullEnclosure s 4 (21)) (F146c s) = true:=by decide +kernel
theorem F146 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (21)-number (F146c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F146n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
