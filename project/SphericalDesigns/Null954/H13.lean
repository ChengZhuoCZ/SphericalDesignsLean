import SphericalDesigns.Null954.G13
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v13(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F130c s
| 1=>F131c s
| 2=>F132c s
| 3=>F133c s
| 4=>F134c s
| 5=>F135c s
| 6=>F136c s
| 7=>F137c s
| 8=>F138c s
| 9=>F139c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e13(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((130:ℤ)+(j.val:ℤ)-125)-number (v13 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F130 s using 1 <;> norm_num [v13]
 · convert F131 s using 1 <;> norm_num [v13]
 · convert F132 s using 1 <;> norm_num [v13]
 · convert F133 s using 1 <;> norm_num [v13]
 · convert F134 s using 1 <;> norm_num [v13]
 · convert F135 s using 1 <;> norm_num [v13]
 · convert F136 s using 1 <;> norm_num [v13]
 · convert F137 s using 1 <;> norm_num [v13]
 · convert F138 s using 1 <;> norm_num [v13]
 · convert F139 s using 1 <;> norm_num [v13]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
