import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F042c(s:Bool):ℤ×ℤ:=if s then (-0x541,0) else (-0x4a2,0)
theorem F042n:∀s:Bool,bothAround (nullEnclosure s 4 (-83)) (F042c s) = true:=by decide +kernel
theorem F042 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-83)-number (F042c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F042n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
