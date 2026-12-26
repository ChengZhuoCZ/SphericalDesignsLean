import SphericalDesigns.Terms954.G01
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v1(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F010cent[(if s then 15 else 0)+n.val]!
| 1=>F011cent[(if s then 15 else 0)+n.val]!
| 2=>F012cent[(if s then 15 else 0)+n.val]!
| 3=>F013cent[(if s then 15 else 0)+n.val]!
| 4=>F014cent[(if s then 15 else 0)+n.val]!
| 5=>F015cent[(if s then 15 else 0)+n.val]!
| 6=>F016cent[(if s then 15 else 0)+n.val]!
| 7=>F017cent[(if s then 15 else 0)+n.val]!
| 8=>F018cent[(if s then 15 else 0)+n.val]!
| 9=>F019cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e1(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((10:ℤ)+(j.val:ℤ)-125)-number (v1 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F010all s n using 1 <;> norm_num [v1]
 · convert F011all s n using 1 <;> norm_num [v1]
 · convert F012all s n using 1 <;> norm_num [v1]
 · convert F013all s n using 1 <;> norm_num [v1]
 · convert F014all s n using 1 <;> norm_num [v1]
 · convert F015all s n using 1 <;> norm_num [v1]
 · convert F016all s n using 1 <;> norm_num [v1]
 · convert F017all s n using 1 <;> norm_num [v1]
 · convert F018all s n using 1 <;> norm_num [v1]
 · convert F019all s n using 1 <;> norm_num [v1]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
