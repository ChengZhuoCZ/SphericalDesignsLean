import SphericalDesigns.Terms954.G15
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v15(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F150cent[(if s then 15 else 0)+n.val]!
| 1=>F151cent[(if s then 15 else 0)+n.val]!
| 2=>F152cent[(if s then 15 else 0)+n.val]!
| 3=>F153cent[(if s then 15 else 0)+n.val]!
| 4=>F154cent[(if s then 15 else 0)+n.val]!
| 5=>F155cent[(if s then 15 else 0)+n.val]!
| 6=>F156cent[(if s then 15 else 0)+n.val]!
| 7=>F157cent[(if s then 15 else 0)+n.val]!
| 8=>F158cent[(if s then 15 else 0)+n.val]!
| 9=>F159cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e15(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((150:ℤ)+(j.val:ℤ)-125)-number (v15 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F150all s n using 1 <;> norm_num [v15]
 · convert F151all s n using 1 <;> norm_num [v15]
 · convert F152all s n using 1 <;> norm_num [v15]
 · convert F153all s n using 1 <;> norm_num [v15]
 · convert F154all s n using 1 <;> norm_num [v15]
 · convert F155all s n using 1 <;> norm_num [v15]
 · convert F156all s n using 1 <;> norm_num [v15]
 · convert F157all s n using 1 <;> norm_num [v15]
 · convert F158all s n using 1 <;> norm_num [v15]
 · convert F159all s n using 1 <;> norm_num [v15]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
