import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F030c(s:Bool):ℤ×ℤ:=if s then (-0x477,0) else (0xca,0)
theorem F030n:∀s:Bool,bothAround (nullEnclosure s 4 (-95)) (F030c s) = true:=by decide +kernel
theorem F030 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-95)-number (F030c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F030n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
