import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F047c(s:Bool):ℤ×ℤ:=if s then (-0xc5d0,0) else (-0x621,0)
theorem F047n:∀s:Bool,bothAround (nullEnclosure s 4 (-78)) (F047c s) = true:=by decide +kernel
theorem F047 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-78)-number (F047c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F047n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
