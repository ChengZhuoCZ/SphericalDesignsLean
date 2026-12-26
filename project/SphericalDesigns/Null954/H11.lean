import SphericalDesigns.Null954.G11
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v11(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F110c s
| 1=>F111c s
| 2=>F112c s
| 3=>F113c s
| 4=>F114c s
| 5=>F115c s
| 6=>F116c s
| 7=>F117c s
| 8=>F118c s
| 9=>F119c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e11(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((110:ℤ)+(j.val:ℤ)-125)-number (v11 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F110 s using 1 <;> norm_num [v11]
 · convert F111 s using 1 <;> norm_num [v11]
 · convert F112 s using 1 <;> norm_num [v11]
 · convert F113 s using 1 <;> norm_num [v11]
 · convert F114 s using 1 <;> norm_num [v11]
 · convert F115 s using 1 <;> norm_num [v11]
 · convert F116 s using 1 <;> norm_num [v11]
 · convert F117 s using 1 <;> norm_num [v11]
 · convert F118 s using 1 <;> norm_num [v11]
 · convert F119 s using 1 <;> norm_num [v11]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
