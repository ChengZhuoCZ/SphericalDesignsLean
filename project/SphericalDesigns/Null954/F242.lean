import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F242c(s:Bool):ℤ×ℤ:=if s then (-0x827,0) else (0x58,0)
theorem F242n:∀s:Bool,bothAround (nullEnclosure s 4 (117)) (F242c s) = true:=by decide +kernel
theorem F242 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (117)-number (F242c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F242n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
