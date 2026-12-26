import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F237c(s:Bool):ℤ×ℤ:=if s then (-0x85a,0) else (-0x85,0)
theorem F237n:∀s:Bool,bothAround (nullEnclosure s 4 (112)) (F237c s) = true:=by decide +kernel
theorem F237 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (112)-number (F237c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F237n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
