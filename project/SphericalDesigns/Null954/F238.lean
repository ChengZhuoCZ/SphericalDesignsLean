import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F238c(s:Bool):ℤ×ℤ:=if s then (-0xaa7,0) else (-0x43,0)
theorem F238n:∀s:Bool,bothAround (nullEnclosure s 4 (113)) (F238c s) = true:=by decide +kernel
theorem F238 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (113)-number (F238c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F238n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
