import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F222c(s:Bool):ℤ×ℤ:=if s then (-0x49a9,0) else (0x6b8,0)
theorem F222n:∀s:Bool,bothAround (nullEnclosure s 4 (97)) (F222c s) = true:=by decide +kernel
theorem F222 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (97)-number (F222c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F222n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
