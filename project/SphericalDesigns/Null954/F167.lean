import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F167c(s:Bool):ℤ×ℤ:=if s then (0x93acba43,0) else (-0x3b95a45,0)
theorem F167n:∀s:Bool,bothAround (nullEnclosure s 4 (42)) (F167c s) = true:=by decide +kernel
theorem F167 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (42)-number (F167c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F167n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
