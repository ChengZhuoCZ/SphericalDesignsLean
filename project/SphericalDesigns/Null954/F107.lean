import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F107c(s:Bool):ℤ×ℤ:=if s then (0x195463ddb,0) else (0x72525f4,0)
theorem F107n:∀s:Bool,bothAround (nullEnclosure s 4 (-18)) (F107c s) = true:=by decide +kernel
theorem F107 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-18)-number (F107c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F107n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
