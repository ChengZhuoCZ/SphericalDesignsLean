import SphericalDesigns.Terms954.G22
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v22(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F220cent[(if s then 15 else 0)+n.val]!
| 1=>F221cent[(if s then 15 else 0)+n.val]!
| 2=>F222cent[(if s then 15 else 0)+n.val]!
| 3=>F223cent[(if s then 15 else 0)+n.val]!
| 4=>F224cent[(if s then 15 else 0)+n.val]!
| 5=>F225cent[(if s then 15 else 0)+n.val]!
| 6=>F226cent[(if s then 15 else 0)+n.val]!
| 7=>F227cent[(if s then 15 else 0)+n.val]!
| 8=>F228cent[(if s then 15 else 0)+n.val]!
| 9=>F229cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e22(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((220:ℤ)+(j.val:ℤ)-125)-number (v22 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F220all s n using 1 <;> norm_num [v22]
 · convert F221all s n using 1 <;> norm_num [v22]
 · convert F222all s n using 1 <;> norm_num [v22]
 · convert F223all s n using 1 <;> norm_num [v22]
 · convert F224all s n using 1 <;> norm_num [v22]
 · convert F225all s n using 1 <;> norm_num [v22]
 · convert F226all s n using 1 <;> norm_num [v22]
 · convert F227all s n using 1 <;> norm_num [v22]
 · convert F228all s n using 1 <;> norm_num [v22]
 · convert F229all s n using 1 <;> norm_num [v22]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
