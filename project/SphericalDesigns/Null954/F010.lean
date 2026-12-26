import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F010c(s:Bool):ℤ×ℤ:=if s then (0x4d,0) else (0x19,0)
theorem F010n:∀s:Bool,bothAround (nullEnclosure s 4 (-115)) (F010c s) = true:=by decide +kernel
theorem F010 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-115)-number (F010c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F010n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
