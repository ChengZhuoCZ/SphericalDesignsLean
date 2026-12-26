import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F104c(s:Bool):ℤ×ℤ:=if s then (0x12152754b,0) else (0x5da5638,0)
theorem F104n:∀s:Bool,bothAround (nullEnclosure s 4 (-21)) (F104c s) = true:=by decide +kernel
theorem F104 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-21)-number (F104c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F104n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
