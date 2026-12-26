import SphericalDesigns.Terms954.G12
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
set_option maxHeartbeats 1200000
def v12(j:ℕ)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j with
| 0=>F120cent[(if s then 15 else 0)+n.val]!
| 1=>F121cent[(if s then 15 else 0)+n.val]!
| 2=>F122cent[(if s then 15 else 0)+n.val]!
| 3=>F123cent[(if s then 15 else 0)+n.val]!
| 4=>F124cent[(if s then 15 else 0)+n.val]!
| 5=>F125cent[(if s then 15 else 0)+n.val]!
| 6=>F126cent[(if s then 15 else 0)+n.val]!
| 7=>F127cent[(if s then 15 else 0)+n.val]!
| 8=>F128cent[(if s then 15 else 0)+n.val]!
| 9=>F129cent[(if s then 15 else 0)+n.val]!
| _=>(0,0)
set_option maxRecDepth 65536 in
theorem e12(j:Fin 10)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((120:ℤ)+(j.val:ℤ)-125)-number (v12 j.val s n)‖ ≤ 2/10^12:=by
 fin_cases j
 · convert F120all s n using 1 <;> norm_num [v12]
 · convert F121all s n using 1 <;> norm_num [v12]
 · convert F122all s n using 1 <;> norm_num [v12]
 · convert F123all s n using 1 <;> norm_num [v12]
 · convert F124all s n using 1 <;> norm_num [v12]
 · convert F125all s n using 1 <;> norm_num [v12]
 · convert F126all s n using 1 <;> norm_num [v12]
 · convert F127all s n using 1 <;> norm_num [v12]
 · convert F128all s n using 1 <;> norm_num [v12]
 · convert F129all s n using 1 <;> norm_num [v12]
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
