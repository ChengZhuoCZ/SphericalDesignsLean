import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F012c(s:Bool):ℤ×ℤ:=if s then (0x191,0) else (0x1c,0)
theorem F012n:∀s:Bool,bothAround (nullEnclosure s 4 (-113)) (F012c s) = true:=by decide +kernel
theorem F012 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-113)-number (F012c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F012n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
