import SphericalDesigns.Terms954.F079P
import SphericalDesigns.Terms954.F079M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F079cent : Array (ℤ×ℤ) := #[(0x3e8a22,0x0),(-0x41ac4,0x0),(-0x1fff219,0x0),(0x64d499,0x0),(0x23349aa,0x0),(-0xbb6b3d,0x0),(-0x26602d9,0x0),(0x124264a,0x0),(0x294e5a3,0x0),(-0x1a1598a,0x0),(-0x2bd775c,0x0),(0x2358cf0,0x0),(0x2dca5be,0x0),(-0x2e36c0a,0x0),(-0x2eeacf3,0x0),(0x41a9d,0x0),(-0x320e,0x0),(-0x2199c0,0x0),(0x4cda7,0x0),(0x253f05,0x0),(-0x8f0a3,0x0),(-0x29149f,0x0),(0xdf6ce,0x0),(0x2d02db,0x0),(-0x1401ec,0x0),(-0x30f95c,0x0),(0x1b37e9,0x0),(0x34e2bd,0x0),(-0x23c2cd,0x0),(-0x38a38d,0x0)]
theorem F079num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F079P n.val) (traceC F079M n.val)) (F079cent[0*15+n.val]!)=true := by decide +kernel
theorem F079num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F079P n.val) (traceC F079M n.val)) (F079cent[1*15+n.val]!)=true := by decide +kernel
theorem F079all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-46)-number (F079cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F079P F079M F079Pw F079Mw F079Pwi F079Mwi F079Pini F079Mini F079Ptrans F079Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F079num0 n
 · exact F079num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
