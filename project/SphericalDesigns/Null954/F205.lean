import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F205c(s:Bool):ℤ×ℤ:=if s then (0x6e80a,0) else (-0x761,0)
theorem F205n:∀s:Bool,bothAround (nullEnclosure s 4 (80)) (F205c s) = true:=by decide +kernel
theorem F205 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (80)-number (F205c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F205n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
