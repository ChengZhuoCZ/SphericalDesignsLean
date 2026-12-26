import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F186c(s:Bool):ℤ×ℤ:=if s then (0xc10812,0) else (-0x180a24,0)
theorem F186n:∀s:Bool,bothAround (nullEnclosure s 4 (61)) (F186c s) = true:=by decide +kernel
theorem F186 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (61)-number (F186c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F186n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
