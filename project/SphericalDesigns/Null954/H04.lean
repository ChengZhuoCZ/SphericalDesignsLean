import SphericalDesigns.Null954.G04
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v4(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F040c s
| 1=>F041c s
| 2=>F042c s
| 3=>F043c s
| 4=>F044c s
| 5=>F045c s
| 6=>F046c s
| 7=>F047c s
| 8=>F048c s
| 9=>F049c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e4(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((40:ℤ)+(j.val:ℤ)-125)-number (v4 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F040 s using 1 <;> norm_num [v4]
 · convert F041 s using 1 <;> norm_num [v4]
 · convert F042 s using 1 <;> norm_num [v4]
 · convert F043 s using 1 <;> norm_num [v4]
 · convert F044 s using 1 <;> norm_num [v4]
 · convert F045 s using 1 <;> norm_num [v4]
 · convert F046 s using 1 <;> norm_num [v4]
 · convert F047 s using 1 <;> norm_num [v4]
 · convert F048 s using 1 <;> norm_num [v4]
 · convert F049 s using 1 <;> norm_num [v4]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
