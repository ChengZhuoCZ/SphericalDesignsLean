import SphericalDesigns.Terms954.G24
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v24(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F240cent[(if s then 15 else 0)+n.val]!
| 1=>F241cent[(if s then 15 else 0)+n.val]!
| 2=>F242cent[(if s then 15 else 0)+n.val]!
| 3=>F243cent[(if s then 15 else 0)+n.val]!
| 4=>F244cent[(if s then 15 else 0)+n.val]!
| 5=>F245cent[(if s then 15 else 0)+n.val]!
| 6=>F246cent[(if s then 15 else 0)+n.val]!
| 7=>F247cent[(if s then 15 else 0)+n.val]!
| 8=>F248cent[(if s then 15 else 0)+n.val]!
| 9=>F249cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e24(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((240:ℤ)+(j.val:ℤ)-125)-number (v24 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F240all s n using 1 <;> norm_num [v24]
 · convert F241all s n using 1 <;> norm_num [v24]
 · convert F242all s n using 1 <;> norm_num [v24]
 · convert F243all s n using 1 <;> norm_num [v24]
 · convert F244all s n using 1 <;> norm_num [v24]
 · convert F245all s n using 1 <;> norm_num [v24]
 · convert F246all s n using 1 <;> norm_num [v24]
 · convert F247all s n using 1 <;> norm_num [v24]
 · convert F248all s n using 1 <;> norm_num [v24]
 · convert F249all s n using 1 <;> norm_num [v24]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
