import SphericalDesigns.Terms954.F244P
import SphericalDesigns.Terms954.F244M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F244cent : Array (ℤ×ℤ) := #[(-0x2,0x0),(-0x1,0x0),(0xe,0x0),(0x14,0x0),(-0xe,0x0),(-0x26,0x0),(0xe,0x0),(0x3b,0x0),(-0xc,0x0),(-0x56,0x0),(0x8,0x0),(0x76,0x0),(-0x2,0x0),(-0x9e,0x0),(-0x8,0x0),(0x1,0x0),(0x0,0x0),(-0x7,0x0),(-0x1,0x0),(0x8,0x0),(0x1,0x0),(-0x9,0x0),(-0x2,0x0),(0xa,0x0),(0x3,0x0),(-0xb,0x0),(-0x4,0x0),(0xd,0x0),(0x5,0x0),(-0xf,0x0)]
theorem F244num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F244P n.val) (traceC F244M n.val)) (F244cent[0*15+n.val]!)=true := by decide +kernel
theorem F244num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F244P n.val) (traceC F244M n.val)) (F244cent[1*15+n.val]!)=true := by decide +kernel
theorem F244all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (119)-number (F244cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F244P F244M F244Pw F244Mw F244Pwi F244Mwi F244Pini F244Mini F244Ptrans F244Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F244num0 n
 · exact F244num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
