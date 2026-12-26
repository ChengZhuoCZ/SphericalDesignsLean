import SphericalDesigns.Null954.G17
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v17(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F170c s
| 1=>F171c s
| 2=>F172c s
| 3=>F173c s
| 4=>F174c s
| 5=>F175c s
| 6=>F176c s
| 7=>F177c s
| 8=>F178c s
| 9=>F179c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e17(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((170:ℤ)+(j.val:ℤ)-125)-number (v17 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F170 s using 1 <;> norm_num [v17]
 · convert F171 s using 1 <;> norm_num [v17]
 · convert F172 s using 1 <;> norm_num [v17]
 · convert F173 s using 1 <;> norm_num [v17]
 · convert F174 s using 1 <;> norm_num [v17]
 · convert F175 s using 1 <;> norm_num [v17]
 · convert F176 s using 1 <;> norm_num [v17]
 · convert F177 s using 1 <;> norm_num [v17]
 · convert F178 s using 1 <;> norm_num [v17]
 · convert F179 s using 1 <;> norm_num [v17]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
