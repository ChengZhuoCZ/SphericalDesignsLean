import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F037c(s:Bool):ℤ×ℤ:=if s then (0x2e0a,0) else (0x99,0)
theorem F037n:∀s:Bool,bothAround (nullEnclosure s 4 (-88)) (F037c s) = true:=by decide +kernel
theorem F037 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-88)-number (F037c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F037n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
