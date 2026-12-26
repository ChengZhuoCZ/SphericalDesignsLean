import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F179c(s:Bool):ℤ×ℤ:=if s then (0xd1ec7e9,0) else (-0x9bb519,0)
theorem F179n:∀s:Bool,bothAround (nullEnclosure s 4 (54)) (F179c s) = true:=by decide +kernel
theorem F179 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (54)-number (F179c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F179n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
