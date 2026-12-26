import SphericalDesigns.Terms954.F132P
import SphericalDesigns.Terms954.F132M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F132cent : Array (ℤ×ℤ) := #[(-0x14d085ce4,0x0),(-0x9923c53,0x0),(0xaa6cca837,0x0),(0xeb1ba911,0x0),(-0xbd5a43e34,0x0),(-0x1b3e2a822,0x0),(0xd19f825d6,0x0),(0x2a4cfff56,0x0),(-0xe701194b4,0x0),(-0x3c185b6ab,0x0),(0xfd6ed3fc5,0x0),(0x50dde0783,0x0),(-0x114d7fe9ad,0x0),(-0x68dc0e5f1,0x0),(0x12d2cff35c,0x0),(0x991959f,0x0),(0x6df41a,0x0),(-0x4e540344,0x0),(-0xa8c7f9f,0x0),(0x56278b67,0x0),(0x136e6d69,0x0),(-0x5de69c8c,0x0),(-0x1ddf8756,0x0),(0x65264b27,0x0),(0x29d55ecc,0x0),(-0x6bb18ce2,0x0),(-0x373f75de,0x0),(0x715820b3,0x0),(0x4603a560,0x0),(-0x75f20763,0x0)]
theorem F132num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F132P n.val) (traceC F132M n.val)) (F132cent[0*15+n.val]!)=true := by decide +kernel
theorem F132num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F132P n.val) (traceC F132M n.val)) (F132cent[1*15+n.val]!)=true := by decide +kernel
theorem F132all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (7)-number (F132cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F132P F132M F132Pw F132Mw F132Pwi F132Mwi F132Pini F132Mini F132Ptrans F132Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F132num0 n
 · exact F132num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
