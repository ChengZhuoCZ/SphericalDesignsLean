import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F006c(s:Bool):ℤ×ℤ:=if s then (-0x109,0) else (0x3,0)
theorem F006n:∀s:Bool,bothAround (nullEnclosure s 4 (-119)) (F006c s) = true:=by decide +kernel
theorem F006 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-119)-number (F006c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F006n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
