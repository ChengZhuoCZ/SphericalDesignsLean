import SphericalDesigns.Null954.G23
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v23(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F230c s
| 1=>F231c s
| 2=>F232c s
| 3=>F233c s
| 4=>F234c s
| 5=>F235c s
| 6=>F236c s
| 7=>F237c s
| 8=>F238c s
| 9=>F239c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e23(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((230:ℤ)+(j.val:ℤ)-125)-number (v23 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F230 s using 1 <;> norm_num [v23]
 · convert F231 s using 1 <;> norm_num [v23]
 · convert F232 s using 1 <;> norm_num [v23]
 · convert F233 s using 1 <;> norm_num [v23]
 · convert F234 s using 1 <;> norm_num [v23]
 · convert F235 s using 1 <;> norm_num [v23]
 · convert F236 s using 1 <;> norm_num [v23]
 · convert F237 s using 1 <;> norm_num [v23]
 · convert F238 s using 1 <;> norm_num [v23]
 · convert F239 s using 1 <;> norm_num [v23]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
