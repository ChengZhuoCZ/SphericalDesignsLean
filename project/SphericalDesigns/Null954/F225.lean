import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F225c(s:Bool):ℤ×ℤ:=if s then (0x1288,0) else (0x35f,0)
theorem F225n:∀s:Bool,bothAround (nullEnclosure s 4 (100)) (F225c s) = true:=by decide +kernel
theorem F225 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (100)-number (F225c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F225n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
