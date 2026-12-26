import SphericalDesigns.Terms954.G05
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v5(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F050cent[(if s then 15 else 0)+n.val]!
| 1=>F051cent[(if s then 15 else 0)+n.val]!
| 2=>F052cent[(if s then 15 else 0)+n.val]!
| 3=>F053cent[(if s then 15 else 0)+n.val]!
| 4=>F054cent[(if s then 15 else 0)+n.val]!
| 5=>F055cent[(if s then 15 else 0)+n.val]!
| 6=>F056cent[(if s then 15 else 0)+n.val]!
| 7=>F057cent[(if s then 15 else 0)+n.val]!
| 8=>F058cent[(if s then 15 else 0)+n.val]!
| 9=>F059cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e5(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((50:ℤ)+(j.val:ℤ)-125)-number (v5 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F050all s n using 1 <;> norm_num [v5]
 · convert F051all s n using 1 <;> norm_num [v5]
 · convert F052all s n using 1 <;> norm_num [v5]
 · convert F053all s n using 1 <;> norm_num [v5]
 · convert F054all s n using 1 <;> norm_num [v5]
 · convert F055all s n using 1 <;> norm_num [v5]
 · convert F056all s n using 1 <;> norm_num [v5]
 · convert F057all s n using 1 <;> norm_num [v5]
 · convert F058all s n using 1 <;> norm_num [v5]
 · convert F059all s n using 1 <;> norm_num [v5]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
