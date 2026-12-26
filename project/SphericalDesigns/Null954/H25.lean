import SphericalDesigns.Null954.G25
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v25(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F250c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e25(j:Fin 1)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((250:ℤ)+(j.val:ℤ)-125)-number (v25 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F250 s using 1 <;> norm_num [v25]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
