import SphericalDesigns.Null954.G05
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v5(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F050c s
| 1=>F051c s
| 2=>F052c s
| 3=>F053c s
| 4=>F054c s
| 5=>F055c s
| 6=>F056c s
| 7=>F057c s
| 8=>F058c s
| 9=>F059c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e5(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((50:ℤ)+(j.val:ℤ)-125)-number (v5 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F050 s using 1 <;> norm_num [v5]
 · convert F051 s using 1 <;> norm_num [v5]
 · convert F052 s using 1 <;> norm_num [v5]
 · convert F053 s using 1 <;> norm_num [v5]
 · convert F054 s using 1 <;> norm_num [v5]
 · convert F055 s using 1 <;> norm_num [v5]
 · convert F056 s using 1 <;> norm_num [v5]
 · convert F057 s using 1 <;> norm_num [v5]
 · convert F058 s using 1 <;> norm_num [v5]
 · convert F059 s using 1 <;> norm_num [v5]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
