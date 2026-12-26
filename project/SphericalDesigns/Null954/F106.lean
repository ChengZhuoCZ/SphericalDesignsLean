import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F106c(s:Bool):ℤ×ℤ:=if s then (0x16c1191b1,0) else (0x6b98ca6,0)
theorem F106n:∀s:Bool,bothAround (nullEnclosure s 4 (-19)) (F106c s) = true:=by decide +kernel
theorem F106 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-19)-number (F106c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F106n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
