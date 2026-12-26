import SphericalDesigns.Terms954.F018P
import SphericalDesigns.Terms954.F018M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F018cent : Array (ℤ×ℤ) := #[(-0x20,0x0),(0x3,0x0),(0x106,0x0),(-0x53,0x0),(-0x123,0x0),(0x9b,0x0),(0x141,0x0),(-0xf3,0x0),(-0x161,0x0),(0x161,0x0),(0x181,0x0),(-0x1e8,0x0),(-0x1a1,0x0),(0x28e,0x0),(0x1bf,0x0),(-0x3,0x0),(0x0,0x0),(0x1c,0x0),(-0x1,0x0),(-0x1f,0x0),(0x2,0x0),(0x23,0x0),(-0x3,0x0),(-0x29,0x0),(0x5,0x0),(0x2f,0x0),(-0x7,0x0),(-0x37,0x0),(0xa,0x0),(0x40,0x0)]
theorem F018num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F018P n.val) (traceC F018M n.val)) (F018cent[0*15+n.val]!)=true := by decide +kernel
theorem F018num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F018P n.val) (traceC F018M n.val)) (F018cent[1*15+n.val]!)=true := by decide +kernel
theorem F018all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-107)-number (F018cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F018P F018M F018Pw F018Mw F018Pwi F018Mwi F018Pini F018Mini F018Ptrans F018Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F018num0 n
 · exact F018num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
