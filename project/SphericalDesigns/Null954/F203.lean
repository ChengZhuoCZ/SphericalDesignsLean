import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F203c(s:Bool):ℤ×ℤ:=if s then (0x5ab5e,0) else (0x443e,0)
theorem F203n:∀s:Bool,bothAround (nullEnclosure s 4 (78)) (F203c s) = true:=by decide +kernel
theorem F203 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (78)-number (F203c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F203n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
