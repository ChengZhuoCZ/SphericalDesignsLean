import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F206c(s:Bool):ℤ×ℤ:=if s then (0x676e0,0) else (-0x1d2a,0)
theorem F206n:∀s:Bool,bothAround (nullEnclosure s 4 (81)) (F206c s) = true:=by decide +kernel
theorem F206 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (81)-number (F206c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F206n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
