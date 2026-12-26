import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F176c(s:Bool):ℤ×ℤ:=if s then (0x1bd9ba9d,0) else (-0x11361af,0)
theorem F176n:∀s:Bool,bothAround (nullEnclosure s 4 (51)) (F176c s) = true:=by decide +kernel
theorem F176 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (51)-number (F176c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F176n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
