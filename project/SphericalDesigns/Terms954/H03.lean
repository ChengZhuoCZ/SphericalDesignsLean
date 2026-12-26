import SphericalDesigns.Terms954.G03
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v3(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F030cent[(if s then 15 else 0)+n.val]!
| 1=>F031cent[(if s then 15 else 0)+n.val]!
| 2=>F032cent[(if s then 15 else 0)+n.val]!
| 3=>F033cent[(if s then 15 else 0)+n.val]!
| 4=>F034cent[(if s then 15 else 0)+n.val]!
| 5=>F035cent[(if s then 15 else 0)+n.val]!
| 6=>F036cent[(if s then 15 else 0)+n.val]!
| 7=>F037cent[(if s then 15 else 0)+n.val]!
| 8=>F038cent[(if s then 15 else 0)+n.val]!
| 9=>F039cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e3(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((30:ℤ)+(j.val:ℤ)-125)-number (v3 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F030all s n using 1 <;> norm_num [v3]
 · convert F031all s n using 1 <;> norm_num [v3]
 · convert F032all s n using 1 <;> norm_num [v3]
 · convert F033all s n using 1 <;> norm_num [v3]
 · convert F034all s n using 1 <;> norm_num [v3]
 · convert F035all s n using 1 <;> norm_num [v3]
 · convert F036all s n using 1 <;> norm_num [v3]
 · convert F037all s n using 1 <;> norm_num [v3]
 · convert F038all s n using 1 <;> norm_num [v3]
 · convert F039all s n using 1 <;> norm_num [v3]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
