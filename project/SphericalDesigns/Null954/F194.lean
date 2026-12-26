import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F194c(s:Bool):ℤ×ℤ:=if s then (-0x47e329,0) else (0x224fb,0)
theorem F194n:∀s:Bool,bothAround (nullEnclosure s 4 (69)) (F194c s) = true:=by decide +kernel
theorem F194 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (69)-number (F194c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F194n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
