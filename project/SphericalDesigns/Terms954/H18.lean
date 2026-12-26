import SphericalDesigns.Terms954.G18
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v18(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F180cent[(if s then 15 else 0)+n.val]!
| 1=>F181cent[(if s then 15 else 0)+n.val]!
| 2=>F182cent[(if s then 15 else 0)+n.val]!
| 3=>F183cent[(if s then 15 else 0)+n.val]!
| 4=>F184cent[(if s then 15 else 0)+n.val]!
| 5=>F185cent[(if s then 15 else 0)+n.val]!
| 6=>F186cent[(if s then 15 else 0)+n.val]!
| 7=>F187cent[(if s then 15 else 0)+n.val]!
| 8=>F188cent[(if s then 15 else 0)+n.val]!
| 9=>F189cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e18(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((180:ℤ)+(j.val:ℤ)-125)-number (v18 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F180all s n using 1 <;> norm_num [v18]
 · convert F181all s n using 1 <;> norm_num [v18]
 · convert F182all s n using 1 <;> norm_num [v18]
 · convert F183all s n using 1 <;> norm_num [v18]
 · convert F184all s n using 1 <;> norm_num [v18]
 · convert F185all s n using 1 <;> norm_num [v18]
 · convert F186all s n using 1 <;> norm_num [v18]
 · convert F187all s n using 1 <;> norm_num [v18]
 · convert F188all s n using 1 <;> norm_num [v18]
 · convert F189all s n using 1 <;> norm_num [v18]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
