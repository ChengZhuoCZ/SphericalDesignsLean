import SphericalDesigns.Null954.G18
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v18(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F180c s
| 1=>F181c s
| 2=>F182c s
| 3=>F183c s
| 4=>F184c s
| 5=>F185c s
| 6=>F186c s
| 7=>F187c s
| 8=>F188c s
| 9=>F189c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e18(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((180:ℤ)+(j.val:ℤ)-125)-number (v18 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F180 s using 1 <;> norm_num [v18]
 · convert F181 s using 1 <;> norm_num [v18]
 · convert F182 s using 1 <;> norm_num [v18]
 · convert F183 s using 1 <;> norm_num [v18]
 · convert F184 s using 1 <;> norm_num [v18]
 · convert F185 s using 1 <;> norm_num [v18]
 · convert F186 s using 1 <;> norm_num [v18]
 · convert F187 s using 1 <;> norm_num [v18]
 · convert F188 s using 1 <;> norm_num [v18]
 · convert F189 s using 1 <;> norm_num [v18]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
