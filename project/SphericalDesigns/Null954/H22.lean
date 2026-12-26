import SphericalDesigns.Null954.G22
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v22(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F220c s
| 1=>F221c s
| 2=>F222c s
| 3=>F223c s
| 4=>F224c s
| 5=>F225c s
| 6=>F226c s
| 7=>F227c s
| 8=>F228c s
| 9=>F229c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e22(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((220:ℤ)+(j.val:ℤ)-125)-number (v22 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F220 s using 1 <;> norm_num [v22]
 · convert F221 s using 1 <;> norm_num [v22]
 · convert F222 s using 1 <;> norm_num [v22]
 · convert F223 s using 1 <;> norm_num [v22]
 · convert F224 s using 1 <;> norm_num [v22]
 · convert F225 s using 1 <;> norm_num [v22]
 · convert F226 s using 1 <;> norm_num [v22]
 · convert F227 s using 1 <;> norm_num [v22]
 · convert F228 s using 1 <;> norm_num [v22]
 · convert F229 s using 1 <;> norm_num [v22]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
