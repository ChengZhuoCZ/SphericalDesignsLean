import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F062c(s:Bool):ℤ×ℤ:=if s then (0x6b9ce,0) else (-0x18b8,0)
theorem F062n:∀s:Bool,bothAround (nullEnclosure s 4 (-63)) (F062c s) = true:=by decide +kernel
theorem F062 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-63)-number (F062c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F062n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
