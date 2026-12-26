import SphericalDesigns.Null954.G20
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v20(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F200c s
| 1=>F201c s
| 2=>F202c s
| 3=>F203c s
| 4=>F204c s
| 5=>F205c s
| 6=>F206c s
| 7=>F207c s
| 8=>F208c s
| 9=>F209c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e20(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((200:ℤ)+(j.val:ℤ)-125)-number (v20 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F200 s using 1 <;> norm_num [v20]
 · convert F201 s using 1 <;> norm_num [v20]
 · convert F202 s using 1 <;> norm_num [v20]
 · convert F203 s using 1 <;> norm_num [v20]
 · convert F204 s using 1 <;> norm_num [v20]
 · convert F205 s using 1 <;> norm_num [v20]
 · convert F206 s using 1 <;> norm_num [v20]
 · convert F207 s using 1 <;> norm_num [v20]
 · convert F208 s using 1 <;> norm_num [v20]
 · convert F209 s using 1 <;> norm_num [v20]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
