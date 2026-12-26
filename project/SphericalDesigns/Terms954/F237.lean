import SphericalDesigns.Terms954.F237P
import SphericalDesigns.Terms954.F237M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F237cent : Array (ℤ×ℤ) := #[(-0x1c,0x0),(0x0,0x0),(0xe7,0x0),(-0xb,0x0),(-0x108,0x0),(0x15,0x0),(0x12f,0x0),(-0x20,0x0),(-0x160,0x0),(0x2d,0x0),(0x19d,0x0),(-0x3b,0x0),(-0x1e9,0x0),(0x4c,0x0),(0x248,0x0),(0x0,0x0),(0x0,0x0),(0x4,0x0),(0x2,0x0),(-0x4,0x0),(-0x5,0x0),(0x4,0x0),(0x7,0x0),(-0x4,0x0),(-0xa,0x0),(0x4,0x0),(0xe,0x0),(-0x4,0x0),(-0x13,0x0),(0x4,0x0)]
theorem F237num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F237P n.val) (traceC F237M n.val)) (F237cent[0*15+n.val]!)=true := by decide +kernel
theorem F237num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F237P n.val) (traceC F237M n.val)) (F237cent[1*15+n.val]!)=true := by decide +kernel
theorem F237all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (112)-number (F237cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F237P F237M F237Pw F237Mw F237Pwi F237Mwi F237Pini F237Mini F237Ptrans F237Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F237num0 n
 · exact F237num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
