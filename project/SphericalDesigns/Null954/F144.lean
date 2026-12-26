import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F144c(s:Bool):ℤ×ℤ:=if s then (0x49fad2849,0) else (-0x82331b6,0)
theorem F144n:∀s:Bool,bothAround (nullEnclosure s 4 (19)) (F144c s) = true:=by decide +kernel
theorem F144 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (19)-number (F144c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F144n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
