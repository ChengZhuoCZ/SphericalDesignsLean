import SphericalDesigns.Terms954.G14
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v14(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F140cent[(if s then 15 else 0)+n.val]!
| 1=>F141cent[(if s then 15 else 0)+n.val]!
| 2=>F142cent[(if s then 15 else 0)+n.val]!
| 3=>F143cent[(if s then 15 else 0)+n.val]!
| 4=>F144cent[(if s then 15 else 0)+n.val]!
| 5=>F145cent[(if s then 15 else 0)+n.val]!
| 6=>F146cent[(if s then 15 else 0)+n.val]!
| 7=>F147cent[(if s then 15 else 0)+n.val]!
| 8=>F148cent[(if s then 15 else 0)+n.val]!
| 9=>F149cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e14(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((140:ℤ)+(j.val:ℤ)-125)-number (v14 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F140all s n using 1 <;> norm_num [v14]
 · convert F141all s n using 1 <;> norm_num [v14]
 · convert F142all s n using 1 <;> norm_num [v14]
 · convert F143all s n using 1 <;> norm_num [v14]
 · convert F144all s n using 1 <;> norm_num [v14]
 · convert F145all s n using 1 <;> norm_num [v14]
 · convert F146all s n using 1 <;> norm_num [v14]
 · convert F147all s n using 1 <;> norm_num [v14]
 · convert F148all s n using 1 <;> norm_num [v14]
 · convert F149all s n using 1 <;> norm_num [v14]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
