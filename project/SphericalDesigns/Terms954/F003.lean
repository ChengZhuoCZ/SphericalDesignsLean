import SphericalDesigns.Terms954.F003P
import SphericalDesigns.Terms954.F003M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F003cent : Array (ℤ×ℤ) := #[(-0x8,0x0),(0x0,0x0),(0x42,0x0),(0x6,0x0),(-0x4c,0x0),(-0xc,0x0),(0x57,0x0),(0x12,0x0),(-0x66,0x0),(-0x1a,0x0),(0x79,0x0),(0x23,0x0),(-0x90,0x0),(-0x2e,0x0),(0xad,0x0),(0x0,0x0),(0x0,0x0),(-0x2,0x0),(0x1,0x0),(0x2,0x0),(-0x1,0x0),(-0x3,0x0),(0x2,0x0),(0x3,0x0),(-0x3,0x0),(-0x3,0x0),(0x5,0x0),(0x3,0x0),(-0x6,0x0),(-0x4,0x0)]
theorem F003num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F003P n.val) (traceC F003M n.val)) (F003cent[0*15+n.val]!)=true := by decide +kernel
theorem F003num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F003P n.val) (traceC F003M n.val)) (F003cent[1*15+n.val]!)=true := by decide +kernel
theorem F003all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-122)-number (F003cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F003P F003M F003Pw F003Mw F003Pwi F003Mwi F003Pini F003Mini F003Ptrans F003Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F003num0 n
 · exact F003num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
