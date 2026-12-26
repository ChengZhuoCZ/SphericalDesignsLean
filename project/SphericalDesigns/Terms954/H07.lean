import SphericalDesigns.Terms954.G07
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v7(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F070cent[(if s then 15 else 0)+n.val]!
| 1=>F071cent[(if s then 15 else 0)+n.val]!
| 2=>F072cent[(if s then 15 else 0)+n.val]!
| 3=>F073cent[(if s then 15 else 0)+n.val]!
| 4=>F074cent[(if s then 15 else 0)+n.val]!
| 5=>F075cent[(if s then 15 else 0)+n.val]!
| 6=>F076cent[(if s then 15 else 0)+n.val]!
| 7=>F077cent[(if s then 15 else 0)+n.val]!
| 8=>F078cent[(if s then 15 else 0)+n.val]!
| 9=>F079cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e7(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((70:ℤ)+(j.val:ℤ)-125)-number (v7 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F070all s n using 1 <;> norm_num [v7]
 · convert F071all s n using 1 <;> norm_num [v7]
 · convert F072all s n using 1 <;> norm_num [v7]
 · convert F073all s n using 1 <;> norm_num [v7]
 · convert F074all s n using 1 <;> norm_num [v7]
 · convert F075all s n using 1 <;> norm_num [v7]
 · convert F076all s n using 1 <;> norm_num [v7]
 · convert F077all s n using 1 <;> norm_num [v7]
 · convert F078all s n using 1 <;> norm_num [v7]
 · convert F079all s n using 1 <;> norm_num [v7]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
