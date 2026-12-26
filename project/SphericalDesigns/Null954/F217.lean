import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F217c(s:Bool):ℤ×ℤ:=if s then (-0xf4df,0) else (0x106,0)
theorem F217n:∀s:Bool,bothAround (nullEnclosure s 4 (92)) (F217c s) = true:=by decide +kernel
theorem F217 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (92)-number (F217c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F217n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
