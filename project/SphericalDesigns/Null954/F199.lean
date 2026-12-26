import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F199c(s:Bool):ℤ×ℤ:=if s then (-0xc9db4,0) else (0x15e2a,0)
theorem F199n:∀s:Bool,bothAround (nullEnclosure s 4 (74)) (F199c s) = true:=by decide +kernel
theorem F199 (s:Bool):‖anchorCoeff s (Operator.realRatio 4) (74)-number (F199c s)‖≤2/10^12:=null_true_centers _ _ _ (by decide) (by decide +kernel) (F199n s)
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
