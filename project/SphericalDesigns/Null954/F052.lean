import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F052c(s:Bool):ℤ×ℤ:=if s then (-0x8181,0) else (0xfb8,0)
theorem F052n:∀s:Bool,bothAround (nullEnclosure s 4 (-73)) (F052c s) = true:=by decide +kernel
theorem F052 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-73)-number (F052c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F052n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
