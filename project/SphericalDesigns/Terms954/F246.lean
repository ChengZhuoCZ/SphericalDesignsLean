import SphericalDesigns.Terms954.F246P
import SphericalDesigns.Terms954.F246M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F246cent : Array (ℤ×ℤ) := #[(0x6,0x0),(0x0,0x0),(-0x31,0x0),(0xb,0x0),(0x38,0x0),(-0x15,0x0),(-0x42,0x0),(0x21,0x0),(0x4e,0x0),(-0x2f,0x0),(-0x5e,0x0),(0x40,0x0),(0x73,0x0),(-0x55,0x0),(-0x8d,0x0),(0x0,0x0),(0x0,0x0),(-0x4,0x0),(-0x1,0x0),(0x4,0x0),(0x2,0x0),(-0x5,0x0),(-0x2,0x0),(0x5,0x0),(0x4,0x0),(-0x6,0x0),(-0x5,0x0),(0x7,0x0),(0x7,0x0),(-0x7,0x0)]
theorem F246num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F246P n.val) (traceC F246M n.val)) (F246cent[0*15+n.val]!)=true := by decide +kernel
theorem F246num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F246P n.val) (traceC F246M n.val)) (F246cent[1*15+n.val]!)=true := by decide +kernel
theorem F246all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (121)-number (F246cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F246P F246M F246Pw F246Mw F246Pwi F246Mwi F246Pini F246Mini F246Ptrans F246Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F246num0 n
 · exact F246num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
