import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F196c(s:Bool):ℤ×ℤ:=if s then (-0x2d2f52,0) else (0x234a7,0)
theorem F196n:∀s:Bool,bothAround (nullEnclosure s 4 (71)) (F196c s) = true:=by decide +kernel
theorem F196 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (71)-number (F196c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F196n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
