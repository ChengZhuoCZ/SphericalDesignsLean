import SphericalDesigns.Null954.G14
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v14(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F140c s
| 1=>F141c s
| 2=>F142c s
| 3=>F143c s
| 4=>F144c s
| 5=>F145c s
| 6=>F146c s
| 7=>F147c s
| 8=>F148c s
| 9=>F149c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e14(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((140:ℤ)+(j.val:ℤ)-125)-number (v14 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F140 s using 1 <;> norm_num [v14]
 · convert F141 s using 1 <;> norm_num [v14]
 · convert F142 s using 1 <;> norm_num [v14]
 · convert F143 s using 1 <;> norm_num [v14]
 · convert F144 s using 1 <;> norm_num [v14]
 · convert F145 s using 1 <;> norm_num [v14]
 · convert F146 s using 1 <;> norm_num [v14]
 · convert F147 s using 1 <;> norm_num [v14]
 · convert F148 s using 1 <;> norm_num [v14]
 · convert F149 s using 1 <;> norm_num [v14]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
