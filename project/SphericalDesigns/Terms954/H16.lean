import SphericalDesigns.Terms954.G16
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v16(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F160cent[(if s then 15 else 0)+n.val]!
| 1=>F161cent[(if s then 15 else 0)+n.val]!
| 2=>F162cent[(if s then 15 else 0)+n.val]!
| 3=>F163cent[(if s then 15 else 0)+n.val]!
| 4=>F164cent[(if s then 15 else 0)+n.val]!
| 5=>F165cent[(if s then 15 else 0)+n.val]!
| 6=>F166cent[(if s then 15 else 0)+n.val]!
| 7=>F167cent[(if s then 15 else 0)+n.val]!
| 8=>F168cent[(if s then 15 else 0)+n.val]!
| 9=>F169cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e16(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((160:ℤ)+(j.val:ℤ)-125)-number (v16 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F160all s n using 1 <;> norm_num [v16]
 · convert F161all s n using 1 <;> norm_num [v16]
 · convert F162all s n using 1 <;> norm_num [v16]
 · convert F163all s n using 1 <;> norm_num [v16]
 · convert F164all s n using 1 <;> norm_num [v16]
 · convert F165all s n using 1 <;> norm_num [v16]
 · convert F166all s n using 1 <;> norm_num [v16]
 · convert F167all s n using 1 <;> norm_num [v16]
 · convert F168all s n using 1 <;> norm_num [v16]
 · convert F169all s n using 1 <;> norm_num [v16]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
