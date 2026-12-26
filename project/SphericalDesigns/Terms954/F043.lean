import SphericalDesigns.Terms954.F043P
import SphericalDesigns.Terms954.F043M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F043cent : Array (ℤ×ℤ) := #[(-0x7ff,0x0),(0x40,0x0),(0x417e,0x0),(-0x625,0x0),(-0x49bc,0x0),(0xb8d,0x0),(0x5349,0x0),(-0x1253,0x0),(-0x5e74,0x0),(0x1ad9,0x0),(0x6b85,0x0),(-0x2595,0x0),(-0x7aca,0x0),(0x3320,0x0),(0x8ca0,0x0),(-0x40,0x0),(-0x3,0x0),(0x20d,0x0),(0x3e,0x0),(-0x25a,0x0),(-0x72,0x0),(0x2bb,0x0),(0xb1,0x0),(-0x338,0x0),(-0xfb,0x0),(0x3d7,0x0),(0x150,0x0),(-0x4a1,0x0),(-0x1b0,0x0),(0x5a0,0x0)]
theorem F043num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F043P n.val) (traceC F043M n.val)) (F043cent[0*15+n.val]!)=true := by decide +kernel
theorem F043num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F043P n.val) (traceC F043M n.val)) (F043cent[1*15+n.val]!)=true := by decide +kernel
theorem F043all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-82)-number (F043cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F043P F043M F043Pw F043Mw F043Pwi F043Mwi F043Pini F043Mini F043Ptrans F043Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F043num0 n
 · exact F043num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
