import SphericalDesigns.Terms954.F051P
import SphericalDesigns.Terms954.F051M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F051cent : Array (ℤ×ℤ) := #[(0x1065,0x0),(-0x1b3,0x0),(-0x8632,0x0),(0x29b8,0x0),(0x9397,0x0),(-0x4de8,0x0),(-0xa0bd,0x0),(0x7a52,0x0),(0xacb0,0x0),(-0xb092,0x0),(-0xb698,0x0),(0xf28c,0x0),(0xbd54,0x0),(-0x14278,0x0),(-0xbf69,0x0),(0x1b3,0x0),(-0xd,0x0),(-0xde8,0x0),(0x14b,0x0),(0xfa3,0x0),(-0x26d,0x0),(-0x11a0,0x0),(0x3d9,0x0),(0x13ed,0x0),(-0x5a0,0x0),(-0x1698,0x0),(0x7dd,0x0),(0x19af,0x0),(-0xaac,0x0),(-0x1d40,0x0)]
theorem F051num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F051P n.val) (traceC F051M n.val)) (F051cent[0*15+n.val]!)=true := by decide +kernel
theorem F051num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F051P n.val) (traceC F051M n.val)) (F051cent[1*15+n.val]!)=true := by decide +kernel
theorem F051all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-74)-number (F051cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F051P F051M F051Pw F051Mw F051Pwi F051Mwi F051Pini F051Mini F051Ptrans F051Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F051num0 n
 · exact F051num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
