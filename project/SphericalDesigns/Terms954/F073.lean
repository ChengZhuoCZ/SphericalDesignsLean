import SphericalDesigns.Terms954.F073P
import SphericalDesigns.Terms954.F073M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F073cent : Array (ℤ×ℤ) := #[(-0x1c64d,0x0),(-0x69e9,0x0),(0xe9297,0x0),(0xa2957,0x0),(-0x123ba7,0x0),(-0x12c3fa,0x0),(0x17b3c5,0x0),(0x1cf527,0x0),(-0x1fd455,0x0),(-0x28c125,0x0),(0x2b51ea,0x0),(0x362054,0x0),(-0x3b01e3,0x0),(-0x44f601,0x0),(0x4fde55,0x0),(0x69dd,0x0),(-0xa4c,0x0),(-0x36257,0x0),(0xfcf5,0x0),(0x3ad92,0x0),(-0x1d5d2,0x0),(-0x3ee0c,0x0),(0x2db7b,0x0),(0x41948,0x0),(-0x4131e,0x0),(-0x426d8,0x0),(0x58238,0x0),(0x40c6f,0x0),(-0x72e52,0x0),(-0x3bd9a,0x0)]
theorem F073num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F073P n.val) (traceC F073M n.val)) (F073cent[0*15+n.val]!)=true := by decide +kernel
theorem F073num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F073P n.val) (traceC F073M n.val)) (F073cent[1*15+n.val]!)=true := by decide +kernel
theorem F073all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-52)-number (F073cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F073P F073M F073Pw F073Mw F073Pwi F073Mwi F073Pini F073Mini F073Ptrans F073Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F073num0 n
 · exact F073num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
