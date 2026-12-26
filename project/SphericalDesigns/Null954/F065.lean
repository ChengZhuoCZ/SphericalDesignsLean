import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F065c(s:Bool):ℤ×ℤ:=if s then (-0x2969,0) else (-0xbe9f,0)
theorem F065n:∀s:Bool,bothAround (nullEnclosure s 4 (-60)) (F065c s) = true:=by decide +kernel
theorem F065 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-60)-number (F065c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F065n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
