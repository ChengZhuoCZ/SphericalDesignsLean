import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F105c(s:Bool):ℤ×ℤ:=if s then (0x145662b7a,0) else (0x64acd30,0)
theorem F105n:∀s:Bool,bothAround (nullEnclosure s 4 (-20)) (F105c s) = true:=by decide +kernel
theorem F105 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-20)-number (F105c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F105n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
