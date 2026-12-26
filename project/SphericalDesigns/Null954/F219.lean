import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F219c(s:Bool):ℤ×ℤ:=if s then (-0xc5d0,0) else (0x621,0)
theorem F219n:∀s:Bool,bothAround (nullEnclosure s 4 (94)) (F219c s) = true:=by decide +kernel
theorem F219 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (94)-number (F219c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F219n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
