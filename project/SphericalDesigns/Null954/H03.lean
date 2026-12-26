import SphericalDesigns.Null954.G03
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v3(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F030c s
| 1=>F031c s
| 2=>F032c s
| 3=>F033c s
| 4=>F034c s
| 5=>F035c s
| 6=>F036c s
| 7=>F037c s
| 8=>F038c s
| 9=>F039c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e3(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((30:ℤ)+(j.val:ℤ)-125)-number (v3 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F030 s using 1 <;> norm_num [v3]
 · convert F031 s using 1 <;> norm_num [v3]
 · convert F032 s using 1 <;> norm_num [v3]
 · convert F033 s using 1 <;> norm_num [v3]
 · convert F034 s using 1 <;> norm_num [v3]
 · convert F035 s using 1 <;> norm_num [v3]
 · convert F036 s using 1 <;> norm_num [v3]
 · convert F037 s using 1 <;> norm_num [v3]
 · convert F038 s using 1 <;> norm_num [v3]
 · convert F039 s using 1 <;> norm_num [v3]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
