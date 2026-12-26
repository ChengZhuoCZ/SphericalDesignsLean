import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F215c(s:Bool):ℤ×ℤ:=if s then (-0xca6d,0) else (-0x8fd,0)
theorem F215n:∀s:Bool,bothAround (nullEnclosure s 4 (90)) (F215c s) = true:=by decide +kernel
theorem F215 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (90)-number (F215c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F215n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
