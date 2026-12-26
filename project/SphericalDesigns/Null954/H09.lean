import SphericalDesigns.Null954.G09
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v9(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F090c s
| 1=>F091c s
| 2=>F092c s
| 3=>F093c s
| 4=>F094c s
| 5=>F095c s
| 6=>F096c s
| 7=>F097c s
| 8=>F098c s
| 9=>F099c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e9(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((90:ℤ)+(j.val:ℤ)-125)-number (v9 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F090 s using 1 <;> norm_num [v9]
 · convert F091 s using 1 <;> norm_num [v9]
 · convert F092 s using 1 <;> norm_num [v9]
 · convert F093 s using 1 <;> norm_num [v9]
 · convert F094 s using 1 <;> norm_num [v9]
 · convert F095 s using 1 <;> norm_num [v9]
 · convert F096 s using 1 <;> norm_num [v9]
 · convert F097 s using 1 <;> norm_num [v9]
 · convert F098 s using 1 <;> norm_num [v9]
 · convert F099 s using 1 <;> norm_num [v9]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
