import SphericalDesigns.Terms954.G23
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v23(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F230cent[(if s then 15 else 0)+n.val]!
| 1=>F231cent[(if s then 15 else 0)+n.val]!
| 2=>F232cent[(if s then 15 else 0)+n.val]!
| 3=>F233cent[(if s then 15 else 0)+n.val]!
| 4=>F234cent[(if s then 15 else 0)+n.val]!
| 5=>F235cent[(if s then 15 else 0)+n.val]!
| 6=>F236cent[(if s then 15 else 0)+n.val]!
| 7=>F237cent[(if s then 15 else 0)+n.val]!
| 8=>F238cent[(if s then 15 else 0)+n.val]!
| 9=>F239cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e23(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((230:ℤ)+(j.val:ℤ)-125)-number (v23 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F230all s n using 1 <;> norm_num [v23]
 · convert F231all s n using 1 <;> norm_num [v23]
 · convert F232all s n using 1 <;> norm_num [v23]
 · convert F233all s n using 1 <;> norm_num [v23]
 · convert F234all s n using 1 <;> norm_num [v23]
 · convert F235all s n using 1 <;> norm_num [v23]
 · convert F236all s n using 1 <;> norm_num [v23]
 · convert F237all s n using 1 <;> norm_num [v23]
 · convert F238all s n using 1 <;> norm_num [v23]
 · convert F239all s n using 1 <;> norm_num [v23]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
