import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F108c(s:Bool):ℤ×ℤ:=if s then (0x1c0ed0b1e,0) else (0x78c1834,0)
theorem F108n:∀s:Bool,bothAround (nullEnclosure s 4 (-17)) (F108c s) = true:=by decide +kernel
theorem F108 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-17)-number (F108c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F108n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
