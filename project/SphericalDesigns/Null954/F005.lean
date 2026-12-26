import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F005c(s:Bool):ℤ×ℤ:=if s then (-0x110,0) else (-0x1,0)
theorem F005n:∀s:Bool,bothAround (nullEnclosure s 4 (-120)) (F005c s) = true:=by decide +kernel
theorem F005 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-120)-number (F005c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F005n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
