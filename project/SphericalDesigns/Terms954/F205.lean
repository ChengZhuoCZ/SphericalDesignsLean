import SphericalDesigns.Terms954.F205P
import SphericalDesigns.Terms954.F205M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F205cent : Array (ℤ×ℤ) := #[(0x9e7,0x0),(0x9,0x0),(-0x511b,0x0),(-0xe9,0x0),(0x5c02,0x0),(0x1d3,0x0),(-0x691f,0x0),(-0x328,0x0),(0x7925,0x0),(0x52c,0x0),(-0x8cb4,0x0),(-0x834,0x0),(0xa48a,0x0),(0xcb4,0x0),(-0xc18a,0x0),(-0xa,0x0),(0x7,0x0),(0x4e,0x0),(-0xa8,0x0),(-0x6b,0x0),(0x139,0x0),(0x99,0x0),(-0x1e9,0x0),(-0xe1,0x0),(0x2be,0x0),(0x14b,0x0),(-0x3bd,0x0),(-0x1e1,0x0),(0x4ed,0x0),(0x2b0,0x0)]
theorem F205num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F205P n.val) (traceC F205M n.val)) (F205cent[0*15+n.val]!)=true := by decide +kernel
theorem F205num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F205P n.val) (traceC F205M n.val)) (F205cent[1*15+n.val]!)=true := by decide +kernel
theorem F205all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (80)-number (F205cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F205P F205M F205Pw F205Mw F205Pwi F205Mwi F205Pini F205Mini F205Ptrans F205Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F205num0 n
 · exact F205num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
