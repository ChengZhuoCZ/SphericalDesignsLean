import SphericalDesigns.Null954.G24
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v24(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F240c s
| 1=>F241c s
| 2=>F242c s
| 3=>F243c s
| 4=>F244c s
| 5=>F245c s
| 6=>F246c s
| 7=>F247c s
| 8=>F248c s
| 9=>F249c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e24(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((240:ℤ)+(j.val:ℤ)-125)-number (v24 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F240 s using 1 <;> norm_num [v24]
 · convert F241 s using 1 <;> norm_num [v24]
 · convert F242 s using 1 <;> norm_num [v24]
 · convert F243 s using 1 <;> norm_num [v24]
 · convert F244 s using 1 <;> norm_num [v24]
 · convert F245 s using 1 <;> norm_num [v24]
 · convert F246 s using 1 <;> norm_num [v24]
 · convert F247 s using 1 <;> norm_num [v24]
 · convert F248 s using 1 <;> norm_num [v24]
 · convert F249 s using 1 <;> norm_num [v24]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
