import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F220c(s:Bool):ℤ×ℤ:=if s then (-0x9e1f,0) else (0x716,0)
theorem F220n:∀s:Bool,bothAround (nullEnclosure s 4 (95)) (F220c s) = true:=by decide +kernel
theorem F220 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (95)-number (F220c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F220n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
