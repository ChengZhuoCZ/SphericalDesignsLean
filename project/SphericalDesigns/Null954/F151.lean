import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F151c(s:Bool):ℤ×ℤ:=if s then (0x327d05c56,0) else (-0x957d8af,0)
theorem F151n:∀s:Bool,bothAround (nullEnclosure s 4 (26)) (F151c s) = true:=by decide +kernel
theorem F151 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (26)-number (F151c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F151n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
