import SphericalDesigns.Terms954.F041P
import SphericalDesigns.Terms954.F041M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F041cent : Array (ℤ×ℤ) := #[(-0x4a4,0x0),(0x4b,0x0),(0x2600,0x0),(-0x72c,0x0),(-0x2a6c,0x0),(0xd6d,0x0),(0x2f4e,0x0),(-0x152b,0x0),(-0x34a8,0x0),(0x1ebb,0x0),(0x3a7f,0x0),(-0x2a88,0x0),(-0x40d1,0x0),(0x3911,0x0),(0x4796,0x0),(-0x4b,0x0),(0x0,0x0),(0x264,0x0),(-0xb,0x0),(-0x2b6,0x0),(0x16,0x0),(0x317,0x0),(-0x24,0x0),(-0x38e,0x0),(0x39,0x0),(0x41d,0x0),(-0x55,0x0),(-0x4cc,0x0),(0x7d,0x0),(0x59f,0x0)]
theorem F041num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F041P n.val) (traceC F041M n.val)) (F041cent[0*15+n.val]!)=true := by decide +kernel
theorem F041num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F041P n.val) (traceC F041M n.val)) (F041cent[1*15+n.val]!)=true := by decide +kernel
theorem F041all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-84)-number (F041cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F041P F041M F041Pw F041Mw F041Pwi F041Mwi F041Pini F041Mini F041Ptrans F041Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F041num0 n
 · exact F041num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
