import SphericalDesigns.Terms954.F216P
import SphericalDesigns.Terms954.F216M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F216cent : Array (ℤ×ℤ) := #[(-0x1d0,0x0),(0x1,0x0),(0xed5,0x0),(-0x11,0x0),(-0x10da,0x0),(0x1b,0x0),(0x134a,0x0),(-0x1d,0x0),(-0x164a,0x0),(0x10,0x0),(0x19fb,0x0),(0x18,0x0),(-0x1e82,0x0),(-0x6c,0x0),(0x240f,0x0),(-0x1,0x0),(-0x1,0x0),(0x6,0x0),(0x22,0x0),(-0x3,0x0),(-0x3f,0x0),(-0x2,0x0),(0x62,0x0),(0xb,0x0),(-0x8e,0x0),(-0x19,0x0),(0xc2,0x0),(0x2d,0x0),(-0x101,0x0),(-0x4b,0x0)]
theorem F216num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F216P n.val) (traceC F216M n.val)) (F216cent[0*15+n.val]!)=true := by decide +kernel
theorem F216num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F216P n.val) (traceC F216M n.val)) (F216cent[1*15+n.val]!)=true := by decide +kernel
theorem F216all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (91)-number (F216cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F216P F216M F216Pw F216Mw F216Pwi F216Mwi F216Pini F216Mini F216Ptrans F216Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F216num0 n
 · exact F216num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
