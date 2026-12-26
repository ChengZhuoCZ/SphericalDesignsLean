import SphericalDesigns.Terms954.F243P
import SphericalDesigns.Terms954.F243M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F243cent : Array (ℤ×ℤ) := #[(-0x7,0x0),(-0x1,0x0),(0x39,0x0),(0x17,0x0),(-0x3f,0x0),(-0x2b,0x0),(0x45,0x0),(0x44,0x0),(-0x4b,0x0),(-0x63,0x0),(0x51,0x0),(0x89,0x0),(-0x56,0x0),(-0xb7,0x0),(0x5a,0x0),(0x1,0x0),(0x0,0x0),(-0x8,0x0),(0x0,0x0),(0x9,0x0),(0x1,0x0),(-0xa,0x0),(-0x1,0x0),(0xb,0x0),(0x2,0x0),(-0xd,0x0),(-0x2,0x0),(0xf,0x0),(0x3,0x0),(-0x12,0x0)]
theorem F243num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F243P n.val) (traceC F243M n.val)) (F243cent[0*15+n.val]!)=true := by decide +kernel
theorem F243num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F243P n.val) (traceC F243M n.val)) (F243cent[1*15+n.val]!)=true := by decide +kernel
theorem F243all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (118)-number (F243cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F243P F243M F243Pw F243Mw F243Pwi F243Mwi F243Pini F243Mini F243Ptrans F243Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F243num0 n
 · exact F243num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
