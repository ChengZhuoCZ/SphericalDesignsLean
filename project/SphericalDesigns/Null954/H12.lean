import SphericalDesigns.Null954.G12
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v12(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F120c s
| 1=>F121c s
| 2=>F122c s
| 3=>F123c s
| 4=>F124c s
| 5=>F125c s
| 6=>F126c s
| 7=>F127c s
| 8=>F128c s
| 9=>F129c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e12(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((120:ℤ)+(j.val:ℤ)-125)-number (v12 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F120 s using 1 <;> norm_num [v12]
 · convert F121 s using 1 <;> norm_num [v12]
 · convert F122 s using 1 <;> norm_num [v12]
 · convert F123 s using 1 <;> norm_num [v12]
 · convert F124 s using 1 <;> norm_num [v12]
 · convert F125 s using 1 <;> norm_num [v12]
 · convert F126 s using 1 <;> norm_num [v12]
 · convert F127 s using 1 <;> norm_num [v12]
 · convert F128 s using 1 <;> norm_num [v12]
 · convert F129 s using 1 <;> norm_num [v12]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
