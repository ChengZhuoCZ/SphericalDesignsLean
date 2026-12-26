import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F089c(s:Bool):ℤ×ℤ:=if s then (0x15fed9e1,0) else (0xe6245a,0)
theorem F089n:∀s:Bool,bothAround (nullEnclosure s 4 (-36)) (F089c s) = true:=by decide +kernel
theorem F089 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-36)-number (F089c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F089n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
