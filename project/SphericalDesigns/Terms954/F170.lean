import SphericalDesigns.Terms954.F170P
import SphericalDesigns.Terms954.F170M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F170cent : Array (ℤ×ℤ) := #[(-0x5aa1be,0x0),(-0x565ec,0x0),(0x2e5f30f,0x0),(0x849be3,0x0),(-0x332631a,0x0),(-0xf6921d,0x0),(0x37f9da4,0x0),(0x1808e94,0x0),(-0x3c9d817,0x0),(-0x225c709,0x0),(0x40e34f3,0x0),(0x2e9c1af,0x0),(-0x4491f66,0x0),(-0x3d044a2,0x0),(0x4762adf,0x0),(0x565bf,0x0),(0x3dba,0x0),(-0x2c311a,0x0),(-0x5ec63,0x0),(0x310960,0x0),(0xb06d0,0x0),(-0x362be7,0x0),(-0x113a61,0x0),(0x3b7f18,0x0),(0x18b1a2,0x0),(-0x40f21e,0x0),(-0x219c85,0x0),(0x466e81,0x0),(0x2c3074,0x0),(-0x4bd6f7,0x0)]
theorem F170num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F170P n.val) (traceC F170M n.val)) (F170cent[0*15+n.val]!)=true := by decide +kernel
theorem F170num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F170P n.val) (traceC F170M n.val)) (F170cent[1*15+n.val]!)=true := by decide +kernel
theorem F170all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (45)-number (F170cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F170P F170M F170Pw F170Mw F170Pwi F170Mwi F170Pini F170Mini F170Ptrans F170Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F170num0 n
 · exact F170num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
