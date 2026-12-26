import SphericalDesigns.Terms954.F222P
import SphericalDesigns.Terms954.F222M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F222cent : Array (ℤ×ℤ) := #[(-0x48,0x0),(-0xc,0x0),(0x24e,0x0),(0x12c,0x0),(-0x283,0x0),(-0x231,0x0),(0x2b3,0x0),(0x372,0x0),(-0x2d6,0x0),(-0x4fc,0x0),(0x2e7,0x0),(0x6dd,0x0),(-0x2dd,0x0),(-0x928,0x0),(0x2ad,0x0),(0xc,0x0),(0x0,0x0),(-0x64,0x0),(-0x8,0x0),(0x71,0x0),(0x10,0x0),(-0x80,0x0),(-0x19,0x0),(0x91,0x0),(0x25,0x0),(-0xa6,0x0),(-0x34,0x0),(0xbf,0x0),(0x47,0x0),(-0xdc,0x0)]
theorem F222num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F222P n.val) (traceC F222M n.val)) (F222cent[0*15+n.val]!)=true := by decide +kernel
theorem F222num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F222P n.val) (traceC F222M n.val)) (F222cent[1*15+n.val]!)=true := by decide +kernel
theorem F222all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (97)-number (F222cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F222P F222M F222Pw F222Mw F222Pwi F222Mwi F222Pini F222Mini F222Ptrans F222Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F222num0 n
 · exact F222num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
