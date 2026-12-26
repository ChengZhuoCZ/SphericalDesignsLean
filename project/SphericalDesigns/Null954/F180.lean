import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F180c(s:Bool):ℤ×ℤ:=if s then (0x9dcc97f,0) else (-0x7dcded,0)
theorem F180n:∀s:Bool,bothAround (nullEnclosure s 4 (55)) (F180c s) = true:=by decide +kernel
theorem F180 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (55)-number (F180c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F180n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
