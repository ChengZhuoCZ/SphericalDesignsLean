import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F233c(s:Bool):ℤ×ℤ:=if s then (0x1025,0) else (-0x170,0)
theorem F233n:∀s:Bool,bothAround (nullEnclosure s 4 (108)) (F233c s) = true:=by decide +kernel
theorem F233 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (108)-number (F233c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F233n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
