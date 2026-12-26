import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F172c(s:Bool):ℤ×ℤ:=if s then (0x3fd19553,0) else (-0x203f4c6,0)
theorem F172n:∀s:Bool,bothAround (nullEnclosure s 4 (47)) (F172c s) = true:=by decide +kernel
theorem F172 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (47)-number (F172c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F172n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
