import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F159c(s:Bool):ℤ×ℤ:=if s then (0x195463ddb,0) else (-0x72525f4,0)
theorem F159n:∀s:Bool,bothAround (nullEnclosure s 4 (34)) (F159c s) = true:=by decide +kernel
theorem F159 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (34)-number (F159c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F159n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
