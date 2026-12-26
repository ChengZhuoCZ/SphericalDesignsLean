import SphericalDesigns.Terms954.F001P
import SphericalDesigns.Terms954.F001M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F001cent : Array (ℤ×ℤ) := #[(-0x9,0x0),(0x0,0x0),(0x4a,0x0),(-0x2,0x0),(-0x54,0x0),(0x4,0x0),(0x60,0x0),(-0x6,0x0),(-0x6e,0x0),(0x9,0x0),(0x80,0x0),(-0xd,0x0),(-0x95,0x0),(0x12,0x0),(0xb0,0x0),(0x0,0x0),(0x0,0x0),(0x1,0x0),(0x1,0x0),(-0x1,0x0),(-0x1,0x0),(0x1,0x0),(0x2,0x0),(-0x1,0x0),(-0x2,0x0),(0x2,0x0),(0x3,0x0),(-0x2,0x0),(-0x4,0x0),(0x3,0x0)]
theorem F001num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F001P n.val) (traceC F001M n.val)) (F001cent[0*15+n.val]!)=true := by decide +kernel
theorem F001num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F001P n.val) (traceC F001M n.val)) (F001cent[1*15+n.val]!)=true := by decide +kernel
theorem F001all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-124)-number (F001cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F001P F001M F001Pw F001Mw F001Pwi F001Mwi F001Pini F001Mini F001Ptrans F001Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F001num0 n
 · exact F001num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
