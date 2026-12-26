import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F152c(s:Bool):ℤ×ℤ:=if s then (0x2f09863dc,0) else (-0x93ca15a,0)
theorem F152n:∀s:Bool,bothAround (nullEnclosure s 4 (27)) (F152c s) = true:=by decide +kernel
theorem F152 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (27)-number (F152c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F152n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
