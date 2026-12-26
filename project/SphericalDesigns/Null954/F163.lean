import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F163c(s:Bool):ℤ×ℤ:=if s then (0xffdc991d,0) else (-0x5697f78,0)
theorem F163n:∀s:Bool,bothAround (nullEnclosure s 4 (38)) (F163c s) = true:=by decide +kernel
theorem F163 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (38)-number (F163c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F163n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
