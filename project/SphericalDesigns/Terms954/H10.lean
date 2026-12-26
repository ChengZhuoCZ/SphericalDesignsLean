import SphericalDesigns.Terms954.G10
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v10(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F100cent[(if s then 15 else 0)+n.val]!
| 1=>F101cent[(if s then 15 else 0)+n.val]!
| 2=>F102cent[(if s then 15 else 0)+n.val]!
| 3=>F103cent[(if s then 15 else 0)+n.val]!
| 4=>F104cent[(if s then 15 else 0)+n.val]!
| 5=>F105cent[(if s then 15 else 0)+n.val]!
| 6=>F106cent[(if s then 15 else 0)+n.val]!
| 7=>F107cent[(if s then 15 else 0)+n.val]!
| 8=>F108cent[(if s then 15 else 0)+n.val]!
| 9=>F109cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e10(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((100:ℤ)+(j.val:ℤ)-125)-number (v10 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F100all s n using 1 <;> norm_num [v10]
 · convert F101all s n using 1 <;> norm_num [v10]
 · convert F102all s n using 1 <;> norm_num [v10]
 · convert F103all s n using 1 <;> norm_num [v10]
 · convert F104all s n using 1 <;> norm_num [v10]
 · convert F105all s n using 1 <;> norm_num [v10]
 · convert F106all s n using 1 <;> norm_num [v10]
 · convert F107all s n using 1 <;> norm_num [v10]
 · convert F108all s n using 1 <;> norm_num [v10]
 · convert F109all s n using 1 <;> norm_num [v10]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
