import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F029c(s:Bool):ℤ×ℤ:=if s then (-0x85a,0) else (0x85,0)
theorem F029n:∀s:Bool,bothAround (nullEnclosure s 4 (-96)) (F029c s) = true:=by decide +kernel
theorem F029 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-96)-number (F029c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F029n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
