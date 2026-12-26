import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F145c(s:Bool):ℤ×ℤ:=if s then (0x46e20c5c1,0) else (-0x8881224,0)
theorem F145n:∀s:Bool,bothAround (nullEnclosure s 4 (20)) (F145c s) = true:=by decide +kernel
theorem F145 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (20)-number (F145c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F145n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
