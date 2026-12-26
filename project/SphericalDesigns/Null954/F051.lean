import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F051c(s:Bool):ℤ×ℤ:=if s then (-0xca6d,0) else (0x8fd,0)
theorem F051n:∀s:Bool,bothAround (nullEnclosure s 4 (-74)) (F051c s) = true:=by decide +kernel
theorem F051 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-74)-number (F051c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F051n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
