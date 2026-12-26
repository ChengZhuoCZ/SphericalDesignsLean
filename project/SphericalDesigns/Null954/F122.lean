import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F122c(s:Bool):ℤ×ℤ:=if s then (0x49fad2849,0) else (0x82331b6,0)
theorem F122n:∀s:Bool,bothAround (nullEnclosure s 4 (-3)) (F122c s) = true:=by decide +kernel
theorem F122 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-3)-number (F122c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F122n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
