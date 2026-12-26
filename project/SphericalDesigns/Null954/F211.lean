import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F211c(s:Bool):ℤ×ℤ:=if s then (0x162d1,0) else (-0x2690,0)
theorem F211n:∀s:Bool,bothAround (nullEnclosure s 4 (86)) (F211c s) = true:=by decide +kernel
theorem F211 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (86)-number (F211c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F211n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
