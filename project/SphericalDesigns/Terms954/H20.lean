import SphericalDesigns.Terms954.G20
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v20(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F200cent[(if s then 15 else 0)+n.val]!
| 1=>F201cent[(if s then 15 else 0)+n.val]!
| 2=>F202cent[(if s then 15 else 0)+n.val]!
| 3=>F203cent[(if s then 15 else 0)+n.val]!
| 4=>F204cent[(if s then 15 else 0)+n.val]!
| 5=>F205cent[(if s then 15 else 0)+n.val]!
| 6=>F206cent[(if s then 15 else 0)+n.val]!
| 7=>F207cent[(if s then 15 else 0)+n.val]!
| 8=>F208cent[(if s then 15 else 0)+n.val]!
| 9=>F209cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e20(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((200:ℤ)+(j.val:ℤ)-125)-number (v20 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F200all s n using 1 <;> norm_num [v20]
 · convert F201all s n using 1 <;> norm_num [v20]
 · convert F202all s n using 1 <;> norm_num [v20]
 · convert F203all s n using 1 <;> norm_num [v20]
 · convert F204all s n using 1 <;> norm_num [v20]
 · convert F205all s n using 1 <;> norm_num [v20]
 · convert F206all s n using 1 <;> norm_num [v20]
 · convert F207all s n using 1 <;> norm_num [v20]
 · convert F208all s n using 1 <;> norm_num [v20]
 · convert F209all s n using 1 <;> norm_num [v20]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
