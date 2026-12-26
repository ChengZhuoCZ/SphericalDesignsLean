import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F045c(s:Bool):ℤ×ℤ:=if s then (-0x734d,0) else (-0x737,0)
theorem F045n:∀s:Bool,bothAround (nullEnclosure s 4 (-80)) (F045c s) = true:=by decide +kernel
theorem F045 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-80)-number (F045c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F045n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
