import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F161c(s:Bool):ℤ×ℤ:=if s then (0x145662b7a,0) else (-0x64acd30,0)
theorem F161n:∀s:Bool,bothAround (nullEnclosure s 4 (36)) (F161c s) = true:=by decide +kernel
theorem F161 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (36)-number (F161c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F161n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
