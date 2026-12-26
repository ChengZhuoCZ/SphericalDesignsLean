import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F118c(s:Bool):ℤ×ℤ:=if s then (0x3ce8cab8a,0) else (0x943ac64,0)
theorem F118n:∀s:Bool,bothAround (nullEnclosure s 4 (-7)) (F118c s) = true:=by decide +kernel
theorem F118 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-7)-number (F118c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F118n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
