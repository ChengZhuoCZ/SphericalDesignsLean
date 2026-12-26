import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F076c(s:Bool):ℤ×ℤ:=if s then (-0x513a0b,0) else (0x2f20a,0)
theorem F076n:∀s:Bool,bothAround (nullEnclosure s 4 (-49)) (F076c s) = true:=by decide +kernel
theorem F076 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-49)-number (F076c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F076n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
