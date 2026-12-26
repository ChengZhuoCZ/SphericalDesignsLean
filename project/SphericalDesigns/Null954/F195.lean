import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F195c(s:Bool):ℤ×ℤ:=if s then (-0x3a9b06,0) else (0x248c2,0)
theorem F195n:∀s:Bool,bothAround (nullEnclosure s 4 (70)) (F195c s) = true:=by decide +kernel
theorem F195 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (70)-number (F195c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F195n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
