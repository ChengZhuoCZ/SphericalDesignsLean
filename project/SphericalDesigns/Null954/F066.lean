import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F066c(s:Bool):ℤ×ℤ:=if s then (-0x57586,0) else (-0x10b47,0)
theorem F066n:∀s:Bool,bothAround (nullEnclosure s 4 (-59)) (F066c s) = true:=by decide +kernel
theorem F066 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-59)-number (F066c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F066n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
