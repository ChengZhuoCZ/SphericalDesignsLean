import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F193c(s:Bool):ℤ×ℤ:=if s then (-0x537288,0) else (0x1afc8,0)
theorem F193n:∀s:Bool,bothAround (nullEnclosure s 4 (68)) (F193c s) = true:=by decide +kernel
theorem F193 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (68)-number (F193c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F193n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
