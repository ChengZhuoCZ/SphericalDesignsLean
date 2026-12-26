import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F110c(s:Bool):ℤ×ℤ:=if s then (0x21f06c487,0) else (0x845c97e,0)
theorem F110n:∀s:Bool,bothAround (nullEnclosure s 4 (-15)) (F110c s) = true:=by decide +kernel
theorem F110 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-15)-number (F110c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F110n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
