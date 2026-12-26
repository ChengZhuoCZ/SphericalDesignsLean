import SphericalDesigns.Terms954.G08
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v8(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F080cent[(if s then 15 else 0)+n.val]!
| 1=>F081cent[(if s then 15 else 0)+n.val]!
| 2=>F082cent[(if s then 15 else 0)+n.val]!
| 3=>F083cent[(if s then 15 else 0)+n.val]!
| 4=>F084cent[(if s then 15 else 0)+n.val]!
| 5=>F085cent[(if s then 15 else 0)+n.val]!
| 6=>F086cent[(if s then 15 else 0)+n.val]!
| 7=>F087cent[(if s then 15 else 0)+n.val]!
| 8=>F088cent[(if s then 15 else 0)+n.val]!
| 9=>F089cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e8(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((80:ℤ)+(j.val:ℤ)-125)-number (v8 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F080all s n using 1 <;> norm_num [v8]
 · convert F081all s n using 1 <;> norm_num [v8]
 · convert F082all s n using 1 <;> norm_num [v8]
 · convert F083all s n using 1 <;> norm_num [v8]
 · convert F084all s n using 1 <;> norm_num [v8]
 · convert F085all s n using 1 <;> norm_num [v8]
 · convert F086all s n using 1 <;> norm_num [v8]
 · convert F087all s n using 1 <;> norm_num [v8]
 · convert F088all s n using 1 <;> norm_num [v8]
 · convert F089all s n using 1 <;> norm_num [v8]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
