import SphericalDesigns.Null954.G19
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v19(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F190c s
| 1=>F191c s
| 2=>F192c s
| 3=>F193c s
| 4=>F194c s
| 5=>F195c s
| 6=>F196c s
| 7=>F197c s
| 8=>F198c s
| 9=>F199c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e19(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((190:ℤ)+(j.val:ℤ)-125)-number (v19 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F190 s using 1 <;> norm_num [v19]
 · convert F191 s using 1 <;> norm_num [v19]
 · convert F192 s using 1 <;> norm_num [v19]
 · convert F193 s using 1 <;> norm_num [v19]
 · convert F194 s using 1 <;> norm_num [v19]
 · convert F195 s using 1 <;> norm_num [v19]
 · convert F196 s using 1 <;> norm_num [v19]
 · convert F197 s using 1 <;> norm_num [v19]
 · convert F198 s using 1 <;> norm_num [v19]
 · convert F199 s using 1 <;> norm_num [v19]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
