import SphericalDesigns.Terms954.G13
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v13(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F130cent[(if s then 15 else 0)+n.val]!
| 1=>F131cent[(if s then 15 else 0)+n.val]!
| 2=>F132cent[(if s then 15 else 0)+n.val]!
| 3=>F133cent[(if s then 15 else 0)+n.val]!
| 4=>F134cent[(if s then 15 else 0)+n.val]!
| 5=>F135cent[(if s then 15 else 0)+n.val]!
| 6=>F136cent[(if s then 15 else 0)+n.val]!
| 7=>F137cent[(if s then 15 else 0)+n.val]!
| 8=>F138cent[(if s then 15 else 0)+n.val]!
| 9=>F139cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e13(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((130:ℤ)+(j.val:ℤ)-125)-number (v13 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F130all s n using 1 <;> norm_num [v13]
 · convert F131all s n using 1 <;> norm_num [v13]
 · convert F132all s n using 1 <;> norm_num [v13]
 · convert F133all s n using 1 <;> norm_num [v13]
 · convert F134all s n using 1 <;> norm_num [v13]
 · convert F135all s n using 1 <;> norm_num [v13]
 · convert F136all s n using 1 <;> norm_num [v13]
 · convert F137all s n using 1 <;> norm_num [v13]
 · convert F138all s n using 1 <;> norm_num [v13]
 · convert F139all s n using 1 <;> norm_num [v13]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
