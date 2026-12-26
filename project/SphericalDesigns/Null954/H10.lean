import SphericalDesigns.Null954.G10
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v10(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F100c s
| 1=>F101c s
| 2=>F102c s
| 3=>F103c s
| 4=>F104c s
| 5=>F105c s
| 6=>F106c s
| 7=>F107c s
| 8=>F108c s
| 9=>F109c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e10(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((100:ℤ)+(j.val:ℤ)-125)-number (v10 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F100 s using 1 <;> norm_num [v10]
 · convert F101 s using 1 <;> norm_num [v10]
 · convert F102 s using 1 <;> norm_num [v10]
 · convert F103 s using 1 <;> norm_num [v10]
 · convert F104 s using 1 <;> norm_num [v10]
 · convert F105 s using 1 <;> norm_num [v10]
 · convert F106 s using 1 <;> norm_num [v10]
 · convert F107 s using 1 <;> norm_num [v10]
 · convert F108 s using 1 <;> norm_num [v10]
 · convert F109 s using 1 <;> norm_num [v10]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
