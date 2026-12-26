import SphericalDesigns.Terms954.F171P
import SphericalDesigns.Terms954.F171M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F171cent : Array (ℤ×ℤ) := #[(-0x3e8a22,0x0),(-0x41ac4,0x0),(0x1fff219,0x0),(0x64d499,0x0),(-0x23349aa,0x0),(-0xbb6b3d,0x0),(0x26602d9,0x0),(0x124264a,0x0),(-0x294e5a3,0x0),(-0x1a1598a,0x0),(0x2bd775c,0x0),(0x2358cf0,0x0),(-0x2dca5be,0x0),(-0x2e36c0a,0x0),(0x2eeacf3,0x0),(0x41a9d,0x0),(0x320e,0x0),(-0x2199c0,0x0),(-0x4cda7,0x0),(0x253f05,0x0),(0x8f0a3,0x0),(-0x29149f,0x0),(-0xdf6ce,0x0),(0x2d02db,0x0),(0x1401ec,0x0),(-0x30f95c,0x0),(-0x1b37e9,0x0),(0x34e2bd,0x0),(0x23c2cd,0x0),(-0x38a38d,0x0)]
theorem F171num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F171P n.val) (traceC F171M n.val)) (F171cent[0*15+n.val]!)=true := by decide +kernel
theorem F171num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F171P n.val) (traceC F171M n.val)) (F171cent[1*15+n.val]!)=true := by decide +kernel
theorem F171all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (46)-number (F171cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F171P F171M F171Pw F171Mw F171Pwi F171Mwi F171Pini F171Mini F171Ptrans F171Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F171num0 n
 · exact F171num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
