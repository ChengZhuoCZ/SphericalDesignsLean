import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F120c(s:Bool):ℤ×ℤ:=if s then (0x43a75cd25,0) else (0x8d9d1d9,0)
theorem F120n:∀s:Bool,bothAround (nullEnclosure s 4 (-5)) (F120c s) = true:=by decide +kernel
theorem F120 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-5)-number (F120c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F120n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
