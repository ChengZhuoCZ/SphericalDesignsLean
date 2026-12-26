import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F147c(s:Bool):ℤ×ℤ:=if s then (0x4051e62d0,0) else (-0x9184fbc,0)
theorem F147n:∀s:Bool,bothAround (nullEnclosure s 4 (22)) (F147c s) = true:=by decide +kernel
theorem F147 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (22)-number (F147c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F147n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
