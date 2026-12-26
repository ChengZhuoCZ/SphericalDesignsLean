import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F095c(s:Bool):ℤ×ℤ:=if s then (0x4ca88c95,0) else (0x24fa5b2,0)
theorem F095n:∀s:Bool,bothAround (nullEnclosure s 4 (-30)) (F095c s) = true:=by decide +kernel
theorem F095 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-30)-number (F095c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F095n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
