import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F003c(s:Bool):ℤ×ℤ:=if s then (-0xd6,0) else (-0x8,0)
theorem F003n:∀s:Bool,bothAround (nullEnclosure s 4 (-122)) (F003c s) = true:=by decide +kernel
theorem F003 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-122)-number (F003c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F003n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
