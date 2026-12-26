import SphericalDesigns.Terms954.F017P
import SphericalDesigns.Terms954.F017M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F017cent : Array (ℤ×ℤ) := #[(-0xd,0x0),(0x3,0x0),(0x6b,0x0),(-0x49,0x0),(-0x74,0x0),(0x88,0x0),(0x7a,0x0),(-0xd7,0x0),(-0x7e,0x0),(0x137,0x0),(0x7c,0x0),(-0x1ac,0x0),(-0x73,0x0),(0x23c,0x0),(0x60,0x0),(-0x3,0x0),(0x0,0x0),(0x18,0x0),(-0x2,0x0),(-0x1b,0x0),(0x4,0x0),(0x1f,0x0),(-0x6,0x0),(-0x23,0x0),(0x9,0x0),(0x29,0x0),(-0xd,0x0),(-0x2f,0x0),(0x11,0x0),(0x36,0x0)]
theorem F017num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F017P n.val) (traceC F017M n.val)) (F017cent[0*15+n.val]!)=true := by decide +kernel
theorem F017num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F017P n.val) (traceC F017M n.val)) (F017cent[1*15+n.val]!)=true := by decide +kernel
theorem F017all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-108)-number (F017cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F017P F017M F017Pw F017Mw F017Pwi F017Mwi F017Pini F017Mini F017Ptrans F017Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F017num0 n
 · exact F017num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
