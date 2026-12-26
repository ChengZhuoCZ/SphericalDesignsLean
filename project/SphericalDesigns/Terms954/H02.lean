import SphericalDesigns.Terms954.G02
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v2(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F020cent[(if s then 15 else 0)+n.val]!
| 1=>F021cent[(if s then 15 else 0)+n.val]!
| 2=>F022cent[(if s then 15 else 0)+n.val]!
| 3=>F023cent[(if s then 15 else 0)+n.val]!
| 4=>F024cent[(if s then 15 else 0)+n.val]!
| 5=>F025cent[(if s then 15 else 0)+n.val]!
| 6=>F026cent[(if s then 15 else 0)+n.val]!
| 7=>F027cent[(if s then 15 else 0)+n.val]!
| 8=>F028cent[(if s then 15 else 0)+n.val]!
| 9=>F029cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e2(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((20:ℤ)+(j.val:ℤ)-125)-number (v2 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F020all s n using 1 <;> norm_num [v2]
 · convert F021all s n using 1 <;> norm_num [v2]
 · convert F022all s n using 1 <;> norm_num [v2]
 · convert F023all s n using 1 <;> norm_num [v2]
 · convert F024all s n using 1 <;> norm_num [v2]
 · convert F025all s n using 1 <;> norm_num [v2]
 · convert F026all s n using 1 <;> norm_num [v2]
 · convert F027all s n using 1 <;> norm_num [v2]
 · convert F028all s n using 1 <;> norm_num [v2]
 · convert F029all s n using 1 <;> norm_num [v2]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
