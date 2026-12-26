import SphericalDesigns.Terms954.F022P
import SphericalDesigns.Terms954.F022M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F022cent : Array (ℤ×ℤ) := #[(-0x67,0x0),(0x1,0x0),(0x34a,0x0),(-0x25,0x0),(-0x3b9,0x0),(0x45,0x0),(0x43d,0x0),(-0x6f,0x0),(-0x4dd,0x0),(0xa6,0x0),(0x59d,0x0),(-0xec,0x0),(-0x686,0x0),(0x149,0x0),(0x79f,0x0),(-0x1,0x0),(0x0,0x0),(0xc,0x0),(0x6,0x0),(-0xe,0x0),(-0xb,0x0),(0x11,0x0),(0x11,0x0),(-0x15,0x0),(-0x18,0x0),(0x1a,0x0),(0x21,0x0),(-0x21,0x0),(-0x2b,0x0),(0x2b,0x0)]
theorem F022num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F022P n.val) (traceC F022M n.val)) (F022cent[0*15+n.val]!)=true := by decide +kernel
theorem F022num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F022P n.val) (traceC F022M n.val)) (F022cent[1*15+n.val]!)=true := by decide +kernel
theorem F022all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-103)-number (F022cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F022P F022M F022Pw F022Mw F022Pwi F022Mwi F022Pini F022Mini F022Ptrans F022Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F022num0 n
 · exact F022num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
