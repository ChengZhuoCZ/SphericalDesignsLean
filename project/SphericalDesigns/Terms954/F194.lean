import SphericalDesigns.Terms954.F194P
import SphericalDesigns.Terms954.F194M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F194cent : Array (ℤ×ℤ) := #[(-0x495e,0x0),(-0x134,0x0),(0x258f3,0x0),(0x1d8e,0x0),(-0x2a6ee,0x0),(-0x3814,0x0),(0x302e9,0x0),(0x5a2e,0x0),(-0x370ba,0x0),(-0x8698,0x0),(0x3f3c6,0x0),(0xc0c8,0x0),(-0x48ffb,0x0),(-0x10d2d,0x0),(0x549d3,0x0),(0x134,0x0),(-0x24,0x0),(-0x9de,0x0),(0x36c,0x0),(0xba0,0x0),(-0x659,0x0),(-0xe04,0x0),(0x9dd,0x0),(0x114f,0x0),(-0xe05,0x0),(-0x15c1,0x0),(0x12df,0x0),(0x1ba5,0x0),(-0x1876,0x0),(-0x2357,0x0)]
theorem F194num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F194P n.val) (traceC F194M n.val)) (F194cent[0*15+n.val]!)=true := by decide +kernel
theorem F194num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F194P n.val) (traceC F194M n.val)) (F194cent[1*15+n.val]!)=true := by decide +kernel
theorem F194all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (69)-number (F194cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F194P F194M F194Pw F194Mw F194Pwi F194Mwi F194Pini F194Mini F194Ptrans F194Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F194num0 n
 · exact F194num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
