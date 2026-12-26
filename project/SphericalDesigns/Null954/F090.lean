import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F090c(s:Bool):ℤ×ℤ:=if s then (0x1bd9ba9d,0) else (0x11361af,0)
theorem F090n:∀s:Bool,bothAround (nullEnclosure s 4 (-35)) (F090c s) = true:=by decide +kernel
theorem F090 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-35)-number (F090c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F090n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
