import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F188c(s:Bool):ℤ×ℤ:=if s then (-0x5ab9e,0) else (-0xa908e,0)
theorem F188n:∀s:Bool,bothAround (nullEnclosure s 4 (63)) (F188c s) = true:=by decide +kernel
theorem F188 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (63)-number (F188c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F188n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
