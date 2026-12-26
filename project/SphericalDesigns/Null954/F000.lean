import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F000c(s:Bool):ℤ×ℤ:=if s then (-0x35,0) else (-0x9,0)
theorem F000n:∀s:Bool,bothAround (nullEnclosure s 4 (-125)) (F000c s) = true:=by decide +kernel
theorem F000 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-125)-number (F000c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F000n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
