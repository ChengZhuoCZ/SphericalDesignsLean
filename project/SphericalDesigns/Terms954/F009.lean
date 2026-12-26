import SphericalDesigns.Terms954.F009P
import SphericalDesigns.Terms954.F009M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F009cent : Array (ℤ×ℤ) := #[(0x13,0x0),(-0x1,0x0),(-0x98,0x0),(0x17,0x0),(0xaa,0x0),(-0x2c,0x0),(-0xc0,0x0),(0x45,0x0),(0xd9,0x0),(-0x64,0x0),(-0xf6,0x0),(0x8b,0x0),(0x118,0x0),(-0xbc,0x0),(-0x13e,0x0),(0x1,0x0),(0x0,0x0),(-0x8,0x0),(0x0,0x0),(0x9,0x0),(0x1,0x0),(-0xa,0x0),(-0x1,0x0),(0xc,0x0),(0x2,0x0),(-0xe,0x0),(-0x2,0x0),(0x10,0x0),(0x3,0x0),(-0x14,0x0)]
theorem F009num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F009P n.val) (traceC F009M n.val)) (F009cent[0*15+n.val]!)=true := by decide +kernel
theorem F009num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F009P n.val) (traceC F009M n.val)) (F009cent[1*15+n.val]!)=true := by decide +kernel
theorem F009all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-116)-number (F009cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F009P F009M F009Pw F009Mw F009Pwi F009Mwi F009Pini F009Mini F009Ptrans F009Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F009num0 n
 · exact F009num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
