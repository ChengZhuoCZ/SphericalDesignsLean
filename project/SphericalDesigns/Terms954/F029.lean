import SphericalDesigns.Terms954.F029P
import SphericalDesigns.Terms954.F029M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F029cent : Array (ℤ×ℤ) := #[(0x96,0x0),(-0xe,0x0),(-0x4cc,0x0),(0x155,0x0),(0x554,0x0),(-0x27d,0x0),(-0x5e5,0x0),(0x3ec,0x0),(0x67c,0x0),(-0x5b0,0x0),(-0x717,0x0),(0x7db,0x0),(0x7b1,0x0),(-0xa85,0x0),(-0x846,0x0),(0xe,0x0),(0x0,0x0),(-0x72,0x0),(0x5,0x0),(0x80,0x0),(-0x9,0x0),(-0x92,0x0),(0xf,0x0),(0xa7,0x0),(-0x16,0x0),(-0xc1,0x0),(0x20,0x0),(0xe0,0x0),(-0x2d,0x0),(-0x105,0x0)]
theorem F029num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F029P n.val) (traceC F029M n.val)) (F029cent[0*15+n.val]!)=true := by decide +kernel
theorem F029num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F029P n.val) (traceC F029M n.val)) (F029cent[1*15+n.val]!)=true := by decide +kernel
theorem F029all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-96)-number (F029cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F029P F029M F029Pw F029Mw F029Pwi F029Mwi F029Pini F029Mini F029Ptrans F029Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F029num0 n
 · exact F029num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
