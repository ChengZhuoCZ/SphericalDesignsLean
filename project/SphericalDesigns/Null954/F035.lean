import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F035c(s:Bool):ℤ×ℤ:=if s then (0x2179,0) else (0x161,0)
theorem F035n:∀s:Bool,bothAround (nullEnclosure s 4 (-90)) (F035c s) = true:=by decide +kernel
theorem F035 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-90)-number (F035c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F035n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
