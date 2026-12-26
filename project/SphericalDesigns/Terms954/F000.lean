import SphericalDesigns.Terms954.F000P
import SphericalDesigns.Terms954.F000M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F000cent : Array (ℤ×ℤ) := #[(-0x8,0x0),(0x0,0x0),(0x43,0x0),(-0x5,0x0),(-0x4c,0x0),(0x9,0x0),(0x57,0x0),(-0xe,0x0),(-0x63,0x0),(0x15,0x0),(0x72,0x0),(-0x1e,0x0),(-0x84,0x0),(0x29,0x0),(0x9a,0x0),(0x0,0x0),(0x0,0x0),(0x2,0x0),(0x0,0x0),(-0x2,0x0),(-0x1,0x0),(0x2,0x0),(0x1,0x0),(-0x3,0x0),(-0x2,0x0),(0x3,0x0),(0x2,0x0),(-0x4,0x0),(-0x3,0x0),(0x5,0x0)]
theorem F000num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F000P n.val) (traceC F000M n.val)) (F000cent[0*15+n.val]!)=true := by decide +kernel
theorem F000num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F000P n.val) (traceC F000M n.val)) (F000cent[1*15+n.val]!)=true := by decide +kernel
theorem F000all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-125)-number (F000cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F000P F000M F000Pw F000Mw F000Pwi F000Mwi F000Pini F000Mini F000Ptrans F000Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F000num0 n
 · exact F000num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
