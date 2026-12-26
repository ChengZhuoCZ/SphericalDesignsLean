import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F058c(s:Bool):ℤ×ℤ:=if s then (0x490a2,0) else (0x2ff2,0)
theorem F058n:∀s:Bool,bothAround (nullEnclosure s 4 (-67)) (F058c s) = true:=by decide +kernel
theorem F058 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-67)-number (F058c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F058n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
