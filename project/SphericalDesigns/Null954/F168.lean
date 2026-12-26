import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F168c(s:Bool):ℤ×ℤ:=if s then (0x7eb460b1,0) else (-0x356c104,0)
theorem F168n:∀s:Bool,bothAround (nullEnclosure s 4 (43)) (F168c s) = true:=by decide +kernel
theorem F168 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (43)-number (F168c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F168n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
