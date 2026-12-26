import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F208c(s:Bool):ℤ×ℤ:=if s then (0x490a2,0) else (-0x2ff2,0)
theorem F208n:∀s:Bool,bothAround (nullEnclosure s 4 (83)) (F208c s) = true:=by decide +kernel
theorem F208 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (83)-number (F208c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F208n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
