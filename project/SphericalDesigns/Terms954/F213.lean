import SphericalDesigns.Terms954.F213P
import SphericalDesigns.Terms954.F213M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F213cent : Array (ℤ×ℤ) := #[(-0xb3,0x0),(0x22,0x0),(0x5c0,0x0),(-0x33c,0x0),(-0x6d7,0x0),(0x607,0x0),(0x85d,0x0),(-0x96e,0x0),(-0xa82,0x0),(0xd89,0x0),(0xd74,0x0),(-0x1276,0x0),(-0x116c,0x0),(0x1853,0x0),(0x16b2,0x0),(-0x22,0x0),(-0x2,0x0),(0x114,0x0),(0x36,0x0),(-0x134,0x0),(-0x65,0x0),(0x157,0x0),(0x9f,0x0),(-0x17e,0x0),(-0xe7,0x0),(0x1a8,0x0),(0x13f,0x0),(-0x1d5,0x0),(-0x1ac,0x0),(0x205,0x0)]
theorem F213num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F213P n.val) (traceC F213M n.val)) (F213cent[0*15+n.val]!)=true := by decide +kernel
theorem F213num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F213P n.val) (traceC F213M n.val)) (F213cent[1*15+n.val]!)=true := by decide +kernel
theorem F213all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (88)-number (F213cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F213P F213M F213Pw F213Mw F213Pwi F213Mwi F213Pini F213Mini F213Ptrans F213Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F213num0 n
 · exact F213num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
