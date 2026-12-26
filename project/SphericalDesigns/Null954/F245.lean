import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F245c(s:Bool):ℤ×ℤ:=if s then (-0x1b1,0) else (0x55,0)
theorem F245n:∀s:Bool,bothAround (nullEnclosure s 4 (120)) (F245c s) = true:=by decide +kernel
theorem F245 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (120)-number (F245c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F245n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
