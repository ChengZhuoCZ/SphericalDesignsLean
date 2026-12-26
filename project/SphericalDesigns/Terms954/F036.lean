import SphericalDesigns.Terms954.F036P
import SphericalDesigns.Terms954.F036M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F036cent : Array (ℤ×ℤ) := #[(0x156,0x0),(0x15,0x0),(-0xaf1,0x0),(-0x207,0x0),(0xc9e,0x0),(0x3c4,0x0),(-0xec5,0x0),(-0x5dd,0x0),(0x1195,0x0),(0x85f,0x0),(-0x153a,0x0),(-0xb54,0x0),(0x19ea,0x0),(0xec7,0x0),(-0x1fe9,0x0),(-0x15,0x0),(0x2,0x0),(0xad,0x0),(-0x32,0x0),(-0xbf,0x0),(0x5d,0x0),(0xd3,0x0),(-0x92,0x0),(-0xe6,0x0),(0xd4,0x0),(0xf9,0x0),(-0x124,0x0),(-0x10b,0x0),(0x186,0x0),(0x11a,0x0)]
theorem F036num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F036P n.val) (traceC F036M n.val)) (F036cent[0*15+n.val]!)=true := by decide +kernel
theorem F036num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F036P n.val) (traceC F036M n.val)) (F036cent[1*15+n.val]!)=true := by decide +kernel
theorem F036all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-89)-number (F036cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F036P F036M F036Pw F036Mw F036Pwi F036Mwi F036Pini F036Mini F036Ptrans F036Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F036num0 n
 · exact F036num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
