import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F170c(s:Bool):ℤ×ℤ:=if s then (0x5b539055,0) else (-0x2a1814c,0)
theorem F170n:∀s:Bool,bothAround (nullEnclosure s 4 (45)) (F170c s) = true:=by decide +kernel
theorem F170 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (45)-number (F170c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F170n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
