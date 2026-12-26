import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F210c(s:Bool):ℤ×ℤ:=if s then (0x25af9,0) else (-0x2cad,0)
theorem F210n:∀s:Bool,bothAround (nullEnclosure s 4 (85)) (F210c s) = true:=by decide +kernel
theorem F210 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (85)-number (F210c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F210n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
