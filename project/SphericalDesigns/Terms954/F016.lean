import SphericalDesigns.Terms954.F016P
import SphericalDesigns.Terms954.F016M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F016cent : Array (ℤ×ℤ) := #[(0x3,0x0),(0x2,0x0),(-0x18,0x0),(-0x3b,0x0),(0x20,0x0),(0x6e,0x0),(-0x2d,0x0),(-0xad,0x0),(0x40,0x0),(0xfa,0x0),(-0x5d,0x0),(-0x158,0x0),(0x86,0x0),(0x1c9,0x0),(-0xbe,0x0),(-0x2,0x0),(0x0,0x0),(0x14,0x0),(-0x3,0x0),(-0x16,0x0),(0x5,0x0),(0x19,0x0),(-0x8,0x0),(-0x1c,0x0),(0xb,0x0),(0x20,0x0),(-0x10,0x0),(-0x25,0x0),(0x15,0x0),(0x2a,0x0)]
theorem F016num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F016P n.val) (traceC F016M n.val)) (F016cent[0*15+n.val]!)=true := by decide +kernel
theorem F016num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F016P n.val) (traceC F016M n.val)) (F016cent[1*15+n.val]!)=true := by decide +kernel
theorem F016all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-109)-number (F016cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F016P F016M F016Pw F016Mw F016Pwi F016Mwi F016Pini F016Mini F016Ptrans F016Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F016num0 n
 · exact F016num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
