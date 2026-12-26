import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F140c(s:Bool):ℤ×ℤ:=if s then (0x54819134b,0) else (-0x5dc3411,0)
theorem F140n:∀s:Bool,bothAround (nullEnclosure s 4 (15)) (F140c s) = true:=by decide +kernel
theorem F140 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (15)-number (F140c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F140n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
