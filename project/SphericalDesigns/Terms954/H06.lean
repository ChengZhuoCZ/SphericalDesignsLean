import SphericalDesigns.Terms954.G06
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v6(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F060cent[(if s then 15 else 0)+n.val]!
| 1=>F061cent[(if s then 15 else 0)+n.val]!
| 2=>F062cent[(if s then 15 else 0)+n.val]!
| 3=>F063cent[(if s then 15 else 0)+n.val]!
| 4=>F064cent[(if s then 15 else 0)+n.val]!
| 5=>F065cent[(if s then 15 else 0)+n.val]!
| 6=>F066cent[(if s then 15 else 0)+n.val]!
| 7=>F067cent[(if s then 15 else 0)+n.val]!
| 8=>F068cent[(if s then 15 else 0)+n.val]!
| 9=>F069cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e6(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((60:ℤ)+(j.val:ℤ)-125)-number (v6 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F060all s n using 1 <;> norm_num [v6]
 · convert F061all s n using 1 <;> norm_num [v6]
 · convert F062all s n using 1 <;> norm_num [v6]
 · convert F063all s n using 1 <;> norm_num [v6]
 · convert F064all s n using 1 <;> norm_num [v6]
 · convert F065all s n using 1 <;> norm_num [v6]
 · convert F066all s n using 1 <;> norm_num [v6]
 · convert F067all s n using 1 <;> norm_num [v6]
 · convert F068all s n using 1 <;> norm_num [v6]
 · convert F069all s n using 1 <;> norm_num [v6]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
