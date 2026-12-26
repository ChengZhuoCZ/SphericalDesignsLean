import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F081c(s:Bool):ℤ×ℤ:=if s then (0x16b82d3,0) else (0x21b73e,0)
theorem F081n:∀s:Bool,bothAround (nullEnclosure s 4 (-44)) (F081c s) = true:=by decide +kernel
theorem F081 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-44)-number (F081c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F081n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
