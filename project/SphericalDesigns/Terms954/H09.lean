import SphericalDesigns.Terms954.G09
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v9(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F090cent[(if s then 15 else 0)+n.val]!
| 1=>F091cent[(if s then 15 else 0)+n.val]!
| 2=>F092cent[(if s then 15 else 0)+n.val]!
| 3=>F093cent[(if s then 15 else 0)+n.val]!
| 4=>F094cent[(if s then 15 else 0)+n.val]!
| 5=>F095cent[(if s then 15 else 0)+n.val]!
| 6=>F096cent[(if s then 15 else 0)+n.val]!
| 7=>F097cent[(if s then 15 else 0)+n.val]!
| 8=>F098cent[(if s then 15 else 0)+n.val]!
| 9=>F099cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e9(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((90:ℤ)+(j.val:ℤ)-125)-number (v9 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F090all s n using 1 <;> norm_num [v9]
 · convert F091all s n using 1 <;> norm_num [v9]
 · convert F092all s n using 1 <;> norm_num [v9]
 · convert F093all s n using 1 <;> norm_num [v9]
 · convert F094all s n using 1 <;> norm_num [v9]
 · convert F095all s n using 1 <;> norm_num [v9]
 · convert F096all s n using 1 <;> norm_num [v9]
 · convert F097all s n using 1 <;> norm_num [v9]
 · convert F098all s n using 1 <;> norm_num [v9]
 · convert F099all s n using 1 <;> norm_num [v9]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
