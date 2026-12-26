import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F015c(s:Bool):ℤ×ℤ:=if s then (0x327,0) else (0xc,0)
theorem F015n:∀s:Bool,bothAround (nullEnclosure s 4 (-110)) (F015c s) = true:=by decide +kernel
theorem F015 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-110)-number (F015c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F015n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
