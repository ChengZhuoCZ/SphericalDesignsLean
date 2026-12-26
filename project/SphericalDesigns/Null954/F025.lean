import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F025c(s:Bool):ℤ×ℤ:=if s then (-0x9fc,0) else (-0x44,0)
theorem F025n:∀s:Bool,bothAround (nullEnclosure s 4 (-100)) (F025c s) = true:=by decide +kernel
theorem F025 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-100)-number (F025c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F025n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
