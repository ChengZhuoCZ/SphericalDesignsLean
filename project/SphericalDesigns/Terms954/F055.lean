import SphericalDesigns.Terms954.F055P
import SphericalDesigns.Terms954.F055M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F055cent : Array (ℤ×ℤ) := #[(0x402c,0x0),(-0x1d4,0x0),(-0x20d92,0x0),(0x2cf2,0x0),(0x24f78,0x0),(-0x5493,0x0),(-0x29baf,0x0),(0x8654,0x0),(0x2f48a,0x0),(-0xc519,0x0),(-0x35c1c,0x0),(0x11472,0x0),(0x3d4b3,0x0),(-0x178d7,0x0),(-0x460da,0x0),(0x1d4,0x0),(0x13,0x0),(-0xeff,0x0),(-0x1d1,0x0),(0x113e,0x0),(0x35b,0x0),(-0x1418,0x0),(-0x52c,0x0),(0x17c7,0x0),(0x746,0x0),(-0x1c7f,0x0),(-0x9a4,0x0),(0x2280,0x0),(0xc41,0x0),(-0x2a14,0x0)]
theorem F055num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F055P n.val) (traceC F055M n.val)) (F055cent[0*15+n.val]!)=true := by decide +kernel
theorem F055num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F055P n.val) (traceC F055M n.val)) (F055cent[1*15+n.val]!)=true := by decide +kernel
theorem F055all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-70)-number (F055cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F055P F055M F055Pw F055Mw F055Pwi F055Mwi F055Pini F055Mini F055Ptrans F055Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F055num0 n
 · exact F055num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
