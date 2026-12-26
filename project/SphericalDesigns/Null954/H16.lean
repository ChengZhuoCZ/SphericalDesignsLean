import SphericalDesigns.Null954.G16
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v16(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F160c s
| 1=>F161c s
| 2=>F162c s
| 3=>F163c s
| 4=>F164c s
| 5=>F165c s
| 6=>F166c s
| 7=>F167c s
| 8=>F168c s
| 9=>F169c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e16(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((160:ℤ)+(j.val:ℤ)-125)-number (v16 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F160 s using 1 <;> norm_num [v16]
 · convert F161 s using 1 <;> norm_num [v16]
 · convert F162 s using 1 <;> norm_num [v16]
 · convert F163 s using 1 <;> norm_num [v16]
 · convert F164 s using 1 <;> norm_num [v16]
 · convert F165 s using 1 <;> norm_num [v16]
 · convert F166 s using 1 <;> norm_num [v16]
 · convert F167 s using 1 <;> norm_num [v16]
 · convert F168 s using 1 <;> norm_num [v16]
 · convert F169 s using 1 <;> norm_num [v16]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
