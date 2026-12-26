import SphericalDesigns.Terms954.F021P
import SphericalDesigns.Terms954.F021M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F021cent : Array (ℤ×ℤ) := #[(-0x5a,0x0),(0x3,0x0),(0x2e4,0x0),(-0x40,0x0),(-0x343,0x0),(0x79,0x0),(0x3b3,0x0),(-0xc0,0x0),(-0x437,0x0),(0x119,0x0),(0x4d3,0x0),(-0x18a,0x0),(-0x58d,0x0),(0x219,0x0),(0x66a,0x0),(-0x3,0x0),(0x0,0x0),(0x15,0x0),(0x4,0x0),(-0x19,0x0),(-0x7,0x0),(0x1d,0x0),(0xb,0x0),(-0x22,0x0),(-0xf,0x0),(0x29,0x0),(0x15,0x0),(-0x31,0x0),(-0x1b,0x0),(0x3c,0x0)]
theorem F021num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F021P n.val) (traceC F021M n.val)) (F021cent[0*15+n.val]!)=true := by decide +kernel
theorem F021num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F021P n.val) (traceC F021M n.val)) (F021cent[1*15+n.val]!)=true := by decide +kernel
theorem F021all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-104)-number (F021cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F021P F021M F021Pw F021Mw F021Pwi F021Mwi F021Pini F021Mini F021Ptrans F021Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F021num0 n
 · exact F021num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
