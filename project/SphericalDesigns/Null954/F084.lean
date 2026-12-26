import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F084c(s:Bool):ℤ×ℤ:=if s then (0x52d8f37,0) else (0x4eaf29,0)
theorem F084n:∀s:Bool,bothAround (nullEnclosure s 4 (-41)) (F084c s) = true:=by decide +kernel
theorem F084 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-41)-number (F084c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F084n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
