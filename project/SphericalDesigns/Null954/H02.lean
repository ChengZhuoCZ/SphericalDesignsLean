import SphericalDesigns.Null954.G02
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v2(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F020c s
| 1=>F021c s
| 2=>F022c s
| 3=>F023c s
| 4=>F024c s
| 5=>F025c s
| 6=>F026c s
| 7=>F027c s
| 8=>F028c s
| 9=>F029c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e2(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((20:ℤ)+(j.val:ℤ)-125)-number (v2 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F020 s using 1 <;> norm_num [v2]
 · convert F021 s using 1 <;> norm_num [v2]
 · convert F022 s using 1 <;> norm_num [v2]
 · convert F023 s using 1 <;> norm_num [v2]
 · convert F024 s using 1 <;> norm_num [v2]
 · convert F025 s using 1 <;> norm_num [v2]
 · convert F026 s using 1 <;> norm_num [v2]
 · convert F027 s using 1 <;> norm_num [v2]
 · convert F028 s using 1 <;> norm_num [v2]
 · convert F029 s using 1 <;> norm_num [v2]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
