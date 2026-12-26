import SphericalDesigns.Null954.G15
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v15(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F150c s
| 1=>F151c s
| 2=>F152c s
| 3=>F153c s
| 4=>F154c s
| 5=>F155c s
| 6=>F156c s
| 7=>F157c s
| 8=>F158c s
| 9=>F159c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e15(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((150:ℤ)+(j.val:ℤ)-125)-number (v15 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F150 s using 1 <;> norm_num [v15]
 · convert F151 s using 1 <;> norm_num [v15]
 · convert F152 s using 1 <;> norm_num [v15]
 · convert F153 s using 1 <;> norm_num [v15]
 · convert F154 s using 1 <;> norm_num [v15]
 · convert F155 s using 1 <;> norm_num [v15]
 · convert F156 s using 1 <;> norm_num [v15]
 · convert F157 s using 1 <;> norm_num [v15]
 · convert F158 s using 1 <;> norm_num [v15]
 · convert F159 s using 1 <;> norm_num [v15]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
