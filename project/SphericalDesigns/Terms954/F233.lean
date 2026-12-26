import SphericalDesigns.Terms954.F233P
import SphericalDesigns.Terms954.F233M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F233cent : Array (ℤ×ℤ) := #[(0xd,0x0),(0x3,0x0),(-0x6b,0x0),(-0x49,0x0),(0x74,0x0),(0x88,0x0),(-0x7a,0x0),(-0xd7,0x0),(0x7e,0x0),(0x137,0x0),(-0x7c,0x0),(-0x1ac,0x0),(0x73,0x0),(0x23c,0x0),(-0x60,0x0),(-0x3,0x0),(0x0,0x0),(0x18,0x0),(0x2,0x0),(-0x1b,0x0),(-0x4,0x0),(0x1f,0x0),(0x6,0x0),(-0x23,0x0),(-0x9,0x0),(0x29,0x0),(0xd,0x0),(-0x2f,0x0),(-0x11,0x0),(0x36,0x0)]
theorem F233num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F233P n.val) (traceC F233M n.val)) (F233cent[0*15+n.val]!)=true := by decide +kernel
theorem F233num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F233P n.val) (traceC F233M n.val)) (F233cent[1*15+n.val]!)=true := by decide +kernel
theorem F233all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (108)-number (F233cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F233P F233M F233Pw F233Mw F233Pwi F233Mwi F233Pini F233Mini F233Ptrans F233Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F233num0 n
 · exact F233num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
