import SphericalDesigns.Terms954.F240P
import SphericalDesigns.Terms954.F240M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F240cent : Array (ℤ×ℤ) := #[(-0x18,0x0),(-0x1,0x0),(0xc2,0x0),(0x13,0x0),(-0xdb,0x0),(-0x24,0x0),(0xf8,0x0),(0x39,0x0),(-0x11b,0x0),(-0x54,0x0),(0x143,0x0),(0x75,0x0),(-0x174,0x0),(-0x9f,0x0),(0x1ad,0x0),(0x1,0x0),(0x0,0x0),(-0x6,0x0),(0x1,0x0),(0x7,0x0),(-0x2,0x0),(-0x9,0x0),(0x3,0x0),(0xa,0x0),(-0x4,0x0),(-0xc,0x0),(0x5,0x0),(0xe,0x0),(-0x7,0x0),(-0x11,0x0)]
theorem F240num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F240P n.val) (traceC F240M n.val)) (F240cent[0*15+n.val]!)=true := by decide +kernel
theorem F240num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F240P n.val) (traceC F240M n.val)) (F240cent[1*15+n.val]!)=true := by decide +kernel
theorem F240all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (115)-number (F240cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F240P F240M F240Pw F240Mw F240Pwi F240Mwi F240Pini F240Mini F240Ptrans F240Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F240num0 n
 · exact F240num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
