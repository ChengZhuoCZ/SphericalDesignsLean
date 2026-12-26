import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F114c(s:Bool):ℤ×ℤ:=if s then (0x2f09863dc,0) else (0x93ca15a,0)
theorem F114n:∀s:Bool,bothAround (nullEnclosure s 4 (-11)) (F114c s) = true:=by decide +kernel
theorem F114 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-11)-number (F114c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F114n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
