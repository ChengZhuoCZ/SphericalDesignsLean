import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F020c(s:Bool):ℤ×ℤ:=if s then (0x1d,0) else (-0x46,0)
theorem F020n:∀s:Bool,bothAround (nullEnclosure s 4 (-105)) (F020c s) = true:=by decide +kernel
theorem F020 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-105)-number (F020c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F020n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
