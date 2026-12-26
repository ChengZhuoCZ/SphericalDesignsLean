import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F101c(s:Bool):ℤ×ℤ:=if s then (0xc4bd63b2,0) else (0x48b8847,0)
theorem F101n:∀s:Bool,bothAround (nullEnclosure s 4 (-24)) (F101c s) = true:=by decide +kernel
theorem F101 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-24)-number (F101c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F101n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
