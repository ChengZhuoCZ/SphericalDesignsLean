import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F074c(s:Bool):ℤ×ℤ:=if s then (-0x5b0b47,0) else (-0xc9d2,0)
theorem F074n:∀s:Bool,bothAround (nullEnclosure s 4 (-51)) (F074c s) = true:=by decide +kernel
theorem F074 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-51)-number (F074c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F074n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
