import SphericalDesigns.Terms954.G21
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v21(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F210cent[(if s then 15 else 0)+n.val]!
| 1=>F211cent[(if s then 15 else 0)+n.val]!
| 2=>F212cent[(if s then 15 else 0)+n.val]!
| 3=>F213cent[(if s then 15 else 0)+n.val]!
| 4=>F214cent[(if s then 15 else 0)+n.val]!
| 5=>F215cent[(if s then 15 else 0)+n.val]!
| 6=>F216cent[(if s then 15 else 0)+n.val]!
| 7=>F217cent[(if s then 15 else 0)+n.val]!
| 8=>F218cent[(if s then 15 else 0)+n.val]!
| 9=>F219cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e21(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((210:ℤ)+(j.val:ℤ)-125)-number (v21 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F210all s n using 1 <;> norm_num [v21]
 · convert F211all s n using 1 <;> norm_num [v21]
 · convert F212all s n using 1 <;> norm_num [v21]
 · convert F213all s n using 1 <;> norm_num [v21]
 · convert F214all s n using 1 <;> norm_num [v21]
 · convert F215all s n using 1 <;> norm_num [v21]
 · convert F216all s n using 1 <;> norm_num [v21]
 · convert F217all s n using 1 <;> norm_num [v21]
 · convert F218all s n using 1 <;> norm_num [v21]
 · convert F219all s n using 1 <;> norm_num [v21]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
