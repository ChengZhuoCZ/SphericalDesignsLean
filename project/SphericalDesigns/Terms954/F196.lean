import SphericalDesigns.Terms954.F196P
import SphericalDesigns.Terms954.F196M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F196cent : Array (ℤ×ℤ) := #[(-0x3451,0x0),(-0x21c,0x0),(0x1ac76,0x0),(0x33dd,0x0),(-0x1e068,0x0),(-0x6148,0x0),(0x21b43,0x0),(0x99c4,0x0),(-0x25e22,0x0),(-0xe015,0x0),(0x2aa01,0x0),(0x13799,0x0),(-0x2ffe2,0x0),(-0x1a475,0x0),(0x360c1,0x0),(0x21d,0x0),(-0x6,0x0),(-0x114c,0x0),(0x92,0x0),(0x13b4,0x0),(-0x108,0x0),(-0x16a5,0x0),(0x18a,0x0),(0x1a4f,0x0),(-0x20f,0x0),(-0x1eda,0x0),(0x288,0x0),(0x2478,0x0),(-0x2e1,0x0),(-0x2b64,0x0)]
theorem F196num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F196P n.val) (traceC F196M n.val)) (F196cent[0*15+n.val]!)=true := by decide +kernel
theorem F196num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F196P n.val) (traceC F196M n.val)) (F196cent[1*15+n.val]!)=true := by decide +kernel
theorem F196all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (71)-number (F196cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F196P F196M F196Pw F196Mw F196Pwi F196Mwi F196Pini F196Mini F196Ptrans F196Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F196num0 n
 · exact F196num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
