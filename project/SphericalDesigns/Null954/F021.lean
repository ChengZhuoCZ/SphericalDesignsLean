import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F021c(s:Bool):ℤ×ℤ:=if s then (-0x1b1,0) else (-0x55,0)
theorem F021n:∀s:Bool,bothAround (nullEnclosure s 4 (-104)) (F021c s) = true:=by decide +kernel
theorem F021 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-104)-number (F021c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F021n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
