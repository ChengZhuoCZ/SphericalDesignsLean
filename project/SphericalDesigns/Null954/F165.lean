import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F165c(s:Bool):ℤ×ℤ:=if s then (0xc4bd63b2,0) else (-0x48b8847,0)
theorem F165n:∀s:Bool,bothAround (nullEnclosure s 4 (40)) (F165c s) = true:=by decide +kernel
theorem F165 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (40)-number (F165c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F165n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
