import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F075c(s:Bool):ℤ×ℤ:=if s then (-0x5ba2b6,0) else (0xb29a,0)
theorem F075n:∀s:Bool,bothAround (nullEnclosure s 4 (-50)) (F075c s) = true:=by decide +kernel
theorem F075 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-50)-number (F075c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F075n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
