import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F013c(s:Bool):ℤ×ℤ:=if s then (0x235,0) else (0x1a,0)
theorem F013n:∀s:Bool,bothAround (nullEnclosure s 4 (-112)) (F013c s) = true:=by decide +kernel
theorem F013 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-112)-number (F013c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F013n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
