import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F079c(s:Bool):ℤ×ℤ:=if s then (0x49bdc0,0) else (0x106dbd,0)
theorem F079n:∀s:Bool,bothAround (nullEnclosure s 4 (-46)) (F079c s) = true:=by decide +kernel
theorem F079 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-46)-number (F079c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F079n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
