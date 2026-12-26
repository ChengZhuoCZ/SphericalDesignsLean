import SphericalDesigns.Terms954.G19
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v19(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F190cent[(if s then 15 else 0)+n.val]!
| 1=>F191cent[(if s then 15 else 0)+n.val]!
| 2=>F192cent[(if s then 15 else 0)+n.val]!
| 3=>F193cent[(if s then 15 else 0)+n.val]!
| 4=>F194cent[(if s then 15 else 0)+n.val]!
| 5=>F195cent[(if s then 15 else 0)+n.val]!
| 6=>F196cent[(if s then 15 else 0)+n.val]!
| 7=>F197cent[(if s then 15 else 0)+n.val]!
| 8=>F198cent[(if s then 15 else 0)+n.val]!
| 9=>F199cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e19(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((190:ℤ)+(j.val:ℤ)-125)-number (v19 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F190all s n using 1 <;> norm_num [v19]
 · convert F191all s n using 1 <;> norm_num [v19]
 · convert F192all s n using 1 <;> norm_num [v19]
 · convert F193all s n using 1 <;> norm_num [v19]
 · convert F194all s n using 1 <;> norm_num [v19]
 · convert F195all s n using 1 <;> norm_num [v19]
 · convert F196all s n using 1 <;> norm_num [v19]
 · convert F197all s n using 1 <;> norm_num [v19]
 · convert F198all s n using 1 <;> norm_num [v19]
 · convert F199all s n using 1 <;> norm_num [v19]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
