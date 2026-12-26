import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F064c(s:Bool):ℤ×ℤ:=if s then (0x376fb,0) else (-0x7bb1,0)
theorem F064n:∀s:Bool,bothAround (nullEnclosure s 4 (-61)) (F064c s) = true:=by decide +kernel
theorem F064 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-61)-number (F064c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F064n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
