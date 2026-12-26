import SphericalDesigns.Terms954.F242P
import SphericalDesigns.Terms954.F242M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F242cent : Array (ℤ×ℤ) := #[(-0xd,0x0),(-0x1,0x0),(0x68,0x0),(0x18,0x0),(-0x74,0x0),(-0x2e,0x0),(0x82,0x0),(0x48,0x0),(-0x91,0x0),(-0x69,0x0),(0xa2,0x0),(0x91,0x0),(-0xb5,0x0),(-0xc3,0x0),(0xc9,0x0),(0x1,0x0),(0x0,0x0),(-0x8,0x0),(0x0,0x0),(0x9,0x0),(0x0,0x0),(-0xb,0x0),(0x0,0x0),(0xc,0x0),(0x0,0x0),(-0xe,0x0),(0x0,0x0),(0x11,0x0),(0x1,0x0),(-0x14,0x0)]
theorem F242num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F242P n.val) (traceC F242M n.val)) (F242cent[0*15+n.val]!)=true := by decide +kernel
theorem F242num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F242P n.val) (traceC F242M n.val)) (F242cent[1*15+n.val]!)=true := by decide +kernel
theorem F242all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (117)-number (F242cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F242P F242M F242Pw F242Mw F242Pwi F242Mwi F242Pini F242Mini F242Ptrans F242Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F242num0 n
 · exact F242num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
