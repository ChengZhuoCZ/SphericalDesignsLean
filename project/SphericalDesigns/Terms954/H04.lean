import SphericalDesigns.Terms954.G04
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v4(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F040cent[(if s then 15 else 0)+n.val]!
| 1=>F041cent[(if s then 15 else 0)+n.val]!
| 2=>F042cent[(if s then 15 else 0)+n.val]!
| 3=>F043cent[(if s then 15 else 0)+n.val]!
| 4=>F044cent[(if s then 15 else 0)+n.val]!
| 5=>F045cent[(if s then 15 else 0)+n.val]!
| 6=>F046cent[(if s then 15 else 0)+n.val]!
| 7=>F047cent[(if s then 15 else 0)+n.val]!
| 8=>F048cent[(if s then 15 else 0)+n.val]!
| 9=>F049cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e4(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((40:ℤ)+(j.val:ℤ)-125)-number (v4 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F040all s n using 1 <;> norm_num [v4]
 · convert F041all s n using 1 <;> norm_num [v4]
 · convert F042all s n using 1 <;> norm_num [v4]
 · convert F043all s n using 1 <;> norm_num [v4]
 · convert F044all s n using 1 <;> norm_num [v4]
 · convert F045all s n using 1 <;> norm_num [v4]
 · convert F046all s n using 1 <;> norm_num [v4]
 · convert F047all s n using 1 <;> norm_num [v4]
 · convert F048all s n using 1 <;> norm_num [v4]
 · convert F049all s n using 1 <;> norm_num [v4]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
