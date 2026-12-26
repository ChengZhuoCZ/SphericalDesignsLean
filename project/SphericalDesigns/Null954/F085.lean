import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F085c(s:Bool):ℤ×ℤ:=if s then (0x73f49ed,0) else (0x644387,0)
theorem F085n:∀s:Bool,bothAround (nullEnclosure s 4 (-40)) (F085c s) = true:=by decide +kernel
theorem F085 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (-40)-number (F085c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F085n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
