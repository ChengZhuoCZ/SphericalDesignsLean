import SphericalDesigns.Null954.G21
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v21(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F210c s
| 1=>F211c s
| 2=>F212c s
| 3=>F213c s
| 4=>F214c s
| 5=>F215c s
| 6=>F216c s
| 7=>F217c s
| 8=>F218c s
| 9=>F219c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e21(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((210:ℤ)+(j.val:ℤ)-125)-number (v21 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F210 s using 1 <;> norm_num [v21]
 · convert F211 s using 1 <;> norm_num [v21]
 · convert F212 s using 1 <;> norm_num [v21]
 · convert F213 s using 1 <;> norm_num [v21]
 · convert F214 s using 1 <;> norm_num [v21]
 · convert F215 s using 1 <;> norm_num [v21]
 · convert F216 s using 1 <;> norm_num [v21]
 · convert F217 s using 1 <;> norm_num [v21]
 · convert F218 s using 1 <;> norm_num [v21]
 · convert F219 s using 1 <;> norm_num [v21]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
