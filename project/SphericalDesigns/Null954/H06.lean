import SphericalDesigns.Null954.G06
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v6(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F060c s
| 1=>F061c s
| 2=>F062c s
| 3=>F063c s
| 4=>F064c s
| 5=>F065c s
| 6=>F066c s
| 7=>F067c s
| 8=>F068c s
| 9=>F069c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e6(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((60:ℤ)+(j.val:ℤ)-125)-number (v6 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F060 s using 1 <;> norm_num [v6]
 · convert F061 s using 1 <;> norm_num [v6]
 · convert F062 s using 1 <;> norm_num [v6]
 · convert F063 s using 1 <;> norm_num [v6]
 · convert F064 s using 1 <;> norm_num [v6]
 · convert F065 s using 1 <;> norm_num [v6]
 · convert F066 s using 1 <;> norm_num [v6]
 · convert F067 s using 1 <;> norm_num [v6]
 · convert F068 s using 1 <;> norm_num [v6]
 · convert F069 s using 1 <;> norm_num [v6]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
