import SphericalDesigns.Terms954.G11
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v11(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F110cent[(if s then 15 else 0)+n.val]!
| 1=>F111cent[(if s then 15 else 0)+n.val]!
| 2=>F112cent[(if s then 15 else 0)+n.val]!
| 3=>F113cent[(if s then 15 else 0)+n.val]!
| 4=>F114cent[(if s then 15 else 0)+n.val]!
| 5=>F115cent[(if s then 15 else 0)+n.val]!
| 6=>F116cent[(if s then 15 else 0)+n.val]!
| 7=>F117cent[(if s then 15 else 0)+n.val]!
| 8=>F118cent[(if s then 15 else 0)+n.val]!
| 9=>F119cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e11(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((110:ℤ)+(j.val:ℤ)-125)-number (v11 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F110all s n using 1 <;> norm_num [v11]
 · convert F111all s n using 1 <;> norm_num [v11]
 · convert F112all s n using 1 <;> norm_num [v11]
 · convert F113all s n using 1 <;> norm_num [v11]
 · convert F114all s n using 1 <;> norm_num [v11]
 · convert F115all s n using 1 <;> norm_num [v11]
 · convert F116all s n using 1 <;> norm_num [v11]
 · convert F117all s n using 1 <;> norm_num [v11]
 · convert F118all s n using 1 <;> norm_num [v11]
 · convert F119all s n using 1 <;> norm_num [v11]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
