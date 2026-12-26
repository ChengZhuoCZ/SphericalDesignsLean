import SphericalDesigns.Terms954.F024P
import SphericalDesigns.Terms954.F024M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F024cent : Array (ℤ×ℤ) := #[(-0x64,0x0),(-0x2,0x0),(0x336,0x0),(0x36,0x0),(-0x3aa,0x0),(-0x64,0x0),(0x439,0x0),(0x9a,0x0),(-0x4ed,0x0),(-0xda,0x0),(0x5ce,0x0),(0x122,0x0),(-0x6e7,0x0),(-0x173,0x0),(0x846,0x0),(0x2,0x0),(0x0,0x0),(-0x12,0x0),(0x9,0x0),(0x14,0x0),(-0x12,0x0),(-0x15,0x0),(0x1c,0x0),(0x16,0x0),(-0x28,0x0),(-0x17,0x0),(0x37,0x0),(0x16,0x0),(-0x4a,0x0),(-0x15,0x0)]
theorem F024num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F024P n.val) (traceC F024M n.val)) (F024cent[0*15+n.val]!)=true := by decide +kernel
theorem F024num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F024P n.val) (traceC F024M n.val)) (F024cent[1*15+n.val]!)=true := by decide +kernel
theorem F024all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-101)-number (F024cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F024P F024M F024Pw F024Mw F024Pwi F024Mwi F024Pini F024Mini F024Ptrans F024Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F024num0 n
 · exact F024num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
