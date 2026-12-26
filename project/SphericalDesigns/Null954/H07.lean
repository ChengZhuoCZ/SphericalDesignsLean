import SphericalDesigns.Null954.G07
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v7(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F070c s
| 1=>F071c s
| 2=>F072c s
| 3=>F073c s
| 4=>F074c s
| 5=>F075c s
| 6=>F076c s
| 7=>F077c s
| 8=>F078c s
| 9=>F079c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e7(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((70:ℤ)+(j.val:ℤ)-125)-number (v7 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F070 s using 1 <;> norm_num [v7]
 · convert F071 s using 1 <;> norm_num [v7]
 · convert F072 s using 1 <;> norm_num [v7]
 · convert F073 s using 1 <;> norm_num [v7]
 · convert F074 s using 1 <;> norm_num [v7]
 · convert F075 s using 1 <;> norm_num [v7]
 · convert F076 s using 1 <;> norm_num [v7]
 · convert F077 s using 1 <;> norm_num [v7]
 · convert F078 s using 1 <;> norm_num [v7]
 · convert F079 s using 1 <;> norm_num [v7]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
