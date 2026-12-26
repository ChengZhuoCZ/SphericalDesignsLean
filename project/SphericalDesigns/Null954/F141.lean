import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F141c(s:Bool):ℤ×ℤ:=if s then (0x5234601ea,0) else (-0x6870aad,0)
theorem F141n:∀s:Bool,bothAround (nullEnclosure s 4 (16)) (F141c s) = true:=by decide +kernel
theorem F141 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (16)-number (F141c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F141n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
