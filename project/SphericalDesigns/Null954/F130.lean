import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F130c(s:Bool):ℤ×ℤ:=if s then (0x5af0a313b,0) else (0x2b06179,0)
theorem F130n:∀s:Bool,bothAround (nullEnclosure s 4 (5)) (F130c s) = true:=by decide +kernel
theorem F130 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (5)-number (F130c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F130n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
