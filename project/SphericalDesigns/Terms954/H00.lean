import SphericalDesigns.Terms954.G00
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v0(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F000cent[(if s then 15 else 0)+n.val]!
| 1=>F001cent[(if s then 15 else 0)+n.val]!
| 2=>F002cent[(if s then 15 else 0)+n.val]!
| 3=>F003cent[(if s then 15 else 0)+n.val]!
| 4=>F004cent[(if s then 15 else 0)+n.val]!
| 5=>F005cent[(if s then 15 else 0)+n.val]!
| 6=>F006cent[(if s then 15 else 0)+n.val]!
| 7=>F007cent[(if s then 15 else 0)+n.val]!
| 8=>F008cent[(if s then 15 else 0)+n.val]!
| 9=>F009cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e0(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((0:ℤ)+(j.val:ℤ)-125)-number (v0 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F000all s n using 1 <;> norm_num [v0]
 · convert F001all s n using 1 <;> norm_num [v0]
 · convert F002all s n using 1 <;> norm_num [v0]
 · convert F003all s n using 1 <;> norm_num [v0]
 · convert F004all s n using 1 <;> norm_num [v0]
 · convert F005all s n using 1 <;> norm_num [v0]
 · convert F006all s n using 1 <;> norm_num [v0]
 · convert F007all s n using 1 <;> norm_num [v0]
 · convert F008all s n using 1 <;> norm_num [v0]
 · convert F009all s n using 1 <;> norm_num [v0]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
