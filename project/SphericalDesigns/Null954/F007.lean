import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F007c(s:Bool):ℤ×ℤ:=if s then (-0xe5,0) else (0x9,0)
theorem F007n:∀s:Bool,bothAround (nullEnclosure s 4 (-118)) (F007c s) = true:=by decide +kernel
theorem F007 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-118)-number (F007c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F007n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
