import SphericalDesigns.Terms954.F201P
import SphericalDesigns.Terms954.F201M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F201cent : Array (ℤ×ℤ) := #[(-0x35,0x0),(-0x104,0x0),(0x1a2,0x0),(0x18f9,0x0),(0xf4,0x0),(-0x2e85,0x0),(-0x5dc,0x0),(0x48c1,0x0),(0xe56,0x0),(-0x686e,0x0),(-0x1b82,0x0),(0x8e64,0x0),(0x2ec8,0x0),(-0xbb96,0x0),(-0x49ec,0x0),(0x104,0x0),(0xf,0x0),(-0x853,0x0),(-0x16c,0x0),(0x949,0x0),(0x2aa,0x0),(-0xa59,0x0),(-0x432,0x0),(0xb81,0x0),(0x616,0x0),(-0xcc2,0x0),(-0x869,0x0),(0xe1b,0x0),(0xb44,0x0),(-0xf8b,0x0)]
theorem F201num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F201P n.val) (traceC F201M n.val)) (F201cent[0*15+n.val]!)=true := by decide +kernel
theorem F201num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F201P n.val) (traceC F201M n.val)) (F201cent[1*15+n.val]!)=true := by decide +kernel
theorem F201all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (76)-number (F201cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F201P F201M F201Pw F201Mw F201Pwi F201Mwi F201Pini F201Mini F201Ptrans F201Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F201num0 n
 · exact F201num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
