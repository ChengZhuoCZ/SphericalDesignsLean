import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F115c(s:Bool):ℤ×ℤ:=if s then (0x327d05c56,0) else (0x957d8af,0)
theorem F115n:∀s:Bool,bothAround (nullEnclosure s 4 (-10)) (F115c s) = true:=by decide +kernel
theorem F115 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-10)-number (F115c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F115n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
