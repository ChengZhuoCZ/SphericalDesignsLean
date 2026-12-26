import SphericalDesigns.Terms954.F229P
import SphericalDesigns.Terms954.F229M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F229cent : Array (ℤ×ℤ) := #[(0x5a,0x0),(0x3,0x0),(-0x2e4,0x0),(-0x40,0x0),(0x343,0x0),(0x79,0x0),(-0x3b3,0x0),(-0xc0,0x0),(0x437,0x0),(0x119,0x0),(-0x4d3,0x0),(-0x18a,0x0),(0x58d,0x0),(0x219,0x0),(-0x66a,0x0),(-0x3,0x0),(0x0,0x0),(0x15,0x0),(-0x4,0x0),(-0x19,0x0),(0x7,0x0),(0x1d,0x0),(-0xb,0x0),(-0x22,0x0),(0xf,0x0),(0x29,0x0),(-0x15,0x0),(-0x31,0x0),(0x1b,0x0),(0x3c,0x0)]
theorem F229num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F229P n.val) (traceC F229M n.val)) (F229cent[0*15+n.val]!)=true := by decide +kernel
theorem F229num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F229P n.val) (traceC F229M n.val)) (F229cent[1*15+n.val]!)=true := by decide +kernel
theorem F229all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (104)-number (F229cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F229P F229M F229Pw F229Mw F229Pwi F229Mwi F229Pini F229Mini F229Ptrans F229Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F229num0 n
 · exact F229num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
