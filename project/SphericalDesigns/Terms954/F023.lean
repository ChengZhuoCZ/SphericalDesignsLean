import SphericalDesigns.Terms954.F023P
import SphericalDesigns.Terms954.F023M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F023cent : Array (ℤ×ℤ) := #[(-0x6b,0x0),(0x0,0x0),(0x36d,0x0),(0x3,0x0),(-0x3e4,0x0),(-0x5,0x0),(0x474,0x0),(0x5,0x0),(-0x525,0x0),(-0x2,0x0),(0x5ff,0x0),(-0x7,0x0),(-0x70a,0x0),(0x19,0x0),(0x851,0x0),(0x0,0x0),(0x0,0x0),(-0x1,0x0),(0x8,0x0),(0x1,0x0),(-0xe,0x0),(0x0,0x0),(0x16,0x0),(-0x2,0x0),(-0x20,0x0),(0x5,0x0),(0x2d,0x0),(-0x9,0x0),(-0x3b,0x0),(0x10,0x0)]
theorem F023num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F023P n.val) (traceC F023M n.val)) (F023cent[0*15+n.val]!)=true := by decide +kernel
theorem F023num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F023P n.val) (traceC F023M n.val)) (F023cent[1*15+n.val]!)=true := by decide +kernel
theorem F023all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-102)-number (F023cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F023P F023M F023Pw F023Mw F023Pwi F023Mwi F023Pini F023Mini F023Ptrans F023Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F023num0 n
 · exact F023num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
