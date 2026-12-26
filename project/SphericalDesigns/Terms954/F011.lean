import SphericalDesigns.Terms954.F011P
import SphericalDesigns.Terms954.F011M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F011cent : Array (ℤ×ℤ) := #[(0x1c,0x0),(0x0,0x0),(-0xe2,0x0),(0xc,0x0),(0xff,0x0),(-0x17,0x0),(-0x123,0x0),(0x25,0x0),(0x14d,0x0),(-0x36,0x0),(-0x180,0x0),(0x4d,0x0),(0x1be,0x0),(-0x6a,0x0),(-0x208,0x0),(0x0,0x0),(0x0,0x0),(-0x4,0x0),(-0x1,0x0),(0x5,0x0),(0x3,0x0),(-0x6,0x0),(-0x4,0x0),(0x7,0x0),(0x6,0x0),(-0x8,0x0),(-0x8,0x0),(0xa,0x0),(0xb,0x0),(-0xd,0x0)]
theorem F011num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F011P n.val) (traceC F011M n.val)) (F011cent[0*15+n.val]!)=true := by decide +kernel
theorem F011num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F011P n.val) (traceC F011M n.val)) (F011cent[1*15+n.val]!)=true := by decide +kernel
theorem F011all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-114)-number (F011cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F011P F011M F011Pw F011Mw F011Pwi F011Mwi F011Pini F011Mini F011Ptrans F011Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F011num0 n
 · exact F011num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
