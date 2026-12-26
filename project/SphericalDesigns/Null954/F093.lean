import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F093c(s:Bool):ℤ×ℤ:=if s then (0x34a9af4f,0) else (0x1be87f9,0)
theorem F093n:∀s:Bool,bothAround (nullEnclosure s 4 (-32)) (F093c s) = true:=by decide +kernel
theorem F093 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-32)-number (F093c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F093n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
