import SphericalDesigns.Terms954.G25
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v25(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F250cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e25(j:Fin 1)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((250:ℤ)+(j.val:ℤ)-125)-number (v25 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F250all s n using 1 <;> norm_num [v25]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
