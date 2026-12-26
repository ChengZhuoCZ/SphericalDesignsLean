import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F019c(s:Bool):ℤ×ℤ:=if s then (0x189,0) else (-0x34,0)
theorem F019n:∀s:Bool,bothAround (nullEnclosure s 4 (-106)) (F019c s) = true:=by decide +kernel
theorem F019 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-106)-number (F019c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F019n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
