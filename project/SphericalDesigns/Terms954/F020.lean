import SphericalDesigns.Terms954.F020P
import SphericalDesigns.Terms954.F020M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F020cent : Array (ℤ×ℤ) := #[(-0x49,0x0),(0x3,0x0),(0x253,0x0),(-0x50,0x0),(-0x29e,0x0),(0x96,0x0),(0x2f3,0x0),(-0xee,0x0),(-0x356,0x0),(0x15b,0x0),(0x3c9,0x0),(-0x1e3,0x0),(-0x44e,0x0),(0x28d,0x0),(0x4e8,0x0),(-0x3,0x0),(0x0,0x0),(0x1b,0x0),(0x2,0x0),(-0x1e,0x0),(-0x3,0x0),(0x23,0x0),(0x5,0x0),(-0x29,0x0),(-0x7,0x0),(0x30,0x0),(0xa,0x0),(-0x39,0x0),(-0xc,0x0),(0x44,0x0)]
theorem F020num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F020P n.val) (traceC F020M n.val)) (F020cent[0*15+n.val]!)=true := by decide +kernel
theorem F020num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F020P n.val) (traceC F020M n.val)) (F020cent[1*15+n.val]!)=true := by decide +kernel
theorem F020all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-105)-number (F020cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F020P F020M F020Pw F020Mw F020Pwi F020Mwi F020Pini F020Mini F020Ptrans F020Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F020num0 n
 · exact F020num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
