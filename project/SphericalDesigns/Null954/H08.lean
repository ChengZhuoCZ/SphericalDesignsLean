import SphericalDesigns.Null954.G08
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v8(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F080c s
| 1=>F081c s
| 2=>F082c s
| 3=>F083c s
| 4=>F084c s
| 5=>F085c s
| 6=>F086c s
| 7=>F087c s
| 8=>F088c s
| 9=>F089c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e8(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((80:ℤ)+(j.val:ℤ)-125)-number (v8 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F080 s using 1 <;> norm_num [v8]
 · convert F081 s using 1 <;> norm_num [v8]
 · convert F082 s using 1 <;> norm_num [v8]
 · convert F083 s using 1 <;> norm_num [v8]
 · convert F084 s using 1 <;> norm_num [v8]
 · convert F085 s using 1 <;> norm_num [v8]
 · convert F086 s using 1 <;> norm_num [v8]
 · convert F087 s using 1 <;> norm_num [v8]
 · convert F088 s using 1 <;> norm_num [v8]
 · convert F089 s using 1 <;> norm_num [v8]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
