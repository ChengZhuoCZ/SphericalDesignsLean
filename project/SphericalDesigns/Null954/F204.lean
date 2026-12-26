import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F204c(s:Bool):ℤ×ℤ:=if s then (0x6b9ce,0) else (0x18b8,0)
theorem F204n:∀s:Bool,bothAround (nullEnclosure s 4 (79)) (F204c s) = true:=by decide +kernel
theorem F204 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (79)-number (F204c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F204n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
