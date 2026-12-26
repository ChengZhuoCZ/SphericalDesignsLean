import SphericalDesigns.Null954.G01
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v1(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F010c s
| 1=>F011c s
| 2=>F012c s
| 3=>F013c s
| 4=>F014c s
| 5=>F015c s
| 6=>F016c s
| 7=>F017c s
| 8=>F018c s
| 9=>F019c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e1(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((10:ℤ)+(j.val:ℤ)-125)-number (v1 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F010 s using 1 <;> norm_num [v1]
 · convert F011 s using 1 <;> norm_num [v1]
 · convert F012 s using 1 <;> norm_num [v1]
 · convert F013 s using 1 <;> norm_num [v1]
 · convert F014 s using 1 <;> norm_num [v1]
 · convert F015 s using 1 <;> norm_num [v1]
 · convert F016 s using 1 <;> norm_num [v1]
 · convert F017 s using 1 <;> norm_num [v1]
 · convert F018 s using 1 <;> norm_num [v1]
 · convert F019 s using 1 <;> norm_num [v1]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
