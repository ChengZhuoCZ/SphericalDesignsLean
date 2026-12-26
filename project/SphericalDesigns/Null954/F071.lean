import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F071c(s:Bool):ℤ×ℤ:=if s then (-0x3a9b06,0) else (-0x248c2,0)
theorem F071n:∀s:Bool,bothAround (nullEnclosure s 4 (-54)) (F071c s) = true:=by decide +kernel
theorem F071 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-54)-number (F071c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F071n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
