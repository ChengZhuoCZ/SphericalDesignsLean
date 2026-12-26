import SphericalDesigns.Terms954.F072P
import SphericalDesigns.Terms954.F072M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F072cent : Array (ℤ×ℤ) := #[(-0x398a9,0x0),(-0x3619,0x0),(0x1d7a9b,0x0),(0x53091,0x0),(-0x2256ab,0x0),(-0x988d8,0x0),(0x28be29,0x0),(0xe97d9,0x0),(-0x3151c2,0x0),(-0x144936,0x0),(0x3c9824,0x0),(0x1a7b91,0x0),(-0x4b2ee1,0x0),(-0x20f8dd,0x0),(0x5dccbf,0x0),(0x360f,0x0),(-0x743,0x0),(-0x1ba3f,0x0),(0xb26e,0x0),(0x1d90c,0x0),(-0x14b25,0x0),(-0x1ec09,0x0),(0x202f5,0x0),(0x1ea95,0x0),(-0x2dd13,0x0),(-0x1cda7,0x0),(0x3dcc5,0x0),(0x18cba,0x0),(-0x50528,0x0),(-0x11d92,0x0)]
theorem F072num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F072P n.val) (traceC F072M n.val)) (F072cent[0*15+n.val]!)=true := by decide +kernel
theorem F072num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F072P n.val) (traceC F072M n.val)) (F072cent[1*15+n.val]!)=true := by decide +kernel
theorem F072all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-53)-number (F072cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F072P F072M F072Pw F072Mw F072Pwi F072Mwi F072Pini F072Mini F072Ptrans F072Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F072num0 n
 · exact F072num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
