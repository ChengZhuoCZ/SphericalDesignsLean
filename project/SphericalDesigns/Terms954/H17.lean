import SphericalDesigns.Terms954.G17
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v17(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F170cent[(if s then 15 else 0)+n.val]!
| 1=>F171cent[(if s then 15 else 0)+n.val]!
| 2=>F172cent[(if s then 15 else 0)+n.val]!
| 3=>F173cent[(if s then 15 else 0)+n.val]!
| 4=>F174cent[(if s then 15 else 0)+n.val]!
| 5=>F175cent[(if s then 15 else 0)+n.val]!
| 6=>F176cent[(if s then 15 else 0)+n.val]!
| 7=>F177cent[(if s then 15 else 0)+n.val]!
| 8=>F178cent[(if s then 15 else 0)+n.val]!
| 9=>F179cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e17(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((170:ℤ)+(j.val:ℤ)-125)-number (v17 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F170all s n using 1 <;> norm_num [v17]
 · convert F171all s n using 1 <;> norm_num [v17]
 · convert F172all s n using 1 <;> norm_num [v17]
 · convert F173all s n using 1 <;> norm_num [v17]
 · convert F174all s n using 1 <;> norm_num [v17]
 · convert F175all s n using 1 <;> norm_num [v17]
 · convert F176all s n using 1 <;> norm_num [v17]
 · convert F177all s n using 1 <;> norm_num [v17]
 · convert F178all s n using 1 <;> norm_num [v17]
 · convert F179all s n using 1 <;> norm_num [v17]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
