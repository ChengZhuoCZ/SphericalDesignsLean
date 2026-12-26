import SphericalDesigns.Null954.G00
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
open BoxFFT
set_option maxHeartbeats 1200000
def v0(j:ℕ)(s:Bool):ℤ×ℤ:=match j with
| 0=>F000c s
| 1=>F001c s
| 2=>F002c s
| 3=>F003c s
| 4=>F004c s
| 5=>F005c s
| 6=>F006c s
| 7=>F007c s
| 8=>F008c s
| 9=>F009c s
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e0(j:Fin 10)(s:Bool):‖anchorCoeff s (Operator.realRatio 4) ((0:ℤ)+(j.val:ℤ)-125)-number (v0 j.val s)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F000 s using 1 <;> norm_num [v0]
 · convert F001 s using 1 <;> norm_num [v0]
 · convert F002 s using 1 <;> norm_num [v0]
 · convert F003 s using 1 <;> norm_num [v0]
 · convert F004 s using 1 <;> norm_num [v0]
 · convert F005 s using 1 <;> norm_num [v0]
 · convert F006 s using 1 <;> norm_num [v0]
 · convert F007 s using 1 <;> norm_num [v0]
 · convert F008 s using 1 <;> norm_num [v0]
 · convert F009 s using 1 <;> norm_num [v0]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Null954
