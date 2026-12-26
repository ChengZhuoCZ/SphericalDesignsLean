import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F240c(s:Bool):ℤ×ℤ:=if s then (-0xb35,0) else (0x23,0)
theorem F240n:∀s:Bool,bothAround (nullEnclosure s 4 (115)) (F240c s) = true:=by decide +kernel
theorem F240 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (115)-number (F240c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F240n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
