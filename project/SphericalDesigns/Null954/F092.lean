import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F092c(s:Bool):ℤ×ℤ:=if s then (0x2b0b9723,0) else (0x17f5e96,0)
theorem F092n:∀s:Bool,bothAround (nullEnclosure s 4 (-33)) (F092c s) = true:=by decide +kernel
theorem F092 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-33)-number (F092c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F092n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
