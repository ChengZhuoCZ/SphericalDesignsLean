import SphericalDesigns.Terms954.F025P
import SphericalDesigns.Terms954.F025M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F025cent : Array (ℤ×ℤ) := #[(-0x50,0x0),(-0x5,0x0),(0x291,0x0),(0x72,0x0),(-0x2f4,0x0),(-0xd4,0x0),(0x372,0x0),(0x14a,0x0),(-0x414,0x0),(-0x1d9,0x0),(0x4e6,0x0),(0x282,0x0),(-0x5f2,0x0),(-0x349,0x0),(0x748,0x0),(0x5,0x0),(0x0,0x0),(-0x26,0x0),(0xb,0x0),(0x2a,0x0),(-0x14,0x0),(-0x2f,0x0),(0x1f,0x0),(0x33,0x0),(-0x2d,0x0),(-0x38,0x0),(0x3f,0x0),(0x3d,0x0),(-0x54,0x0),(-0x42,0x0)]
theorem F025num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F025P n.val) (traceC F025M n.val)) (F025cent[0*15+n.val]!)=true := by decide +kernel
theorem F025num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F025P n.val) (traceC F025M n.val)) (F025cent[1*15+n.val]!)=true := by decide +kernel
theorem F025all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-100)-number (F025cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F025P F025M F025Pw F025Mw F025Pwi F025Mwi F025Pini F025Mini F025Ptrans F025Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F025num0 n
 · exact F025num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
