import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F139c(s:Bool):ℤ×ℤ:=if s then (0x568c93674,0) else (-0x522c9c1,0)
theorem F139n:∀s:Bool,bothAround (nullEnclosure s 4 (14)) (F139c s) = true:=by decide +kernel
theorem F139 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (14)-number (F139c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F139n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
