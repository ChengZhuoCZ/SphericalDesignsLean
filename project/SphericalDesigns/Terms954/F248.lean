import SphericalDesigns.Terms954.F248P
import SphericalDesigns.Terms954.F248M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F248cent : Array (ℤ×ℤ) := #[(0x9,0x0),(0x0,0x0),(-0x4a,0x0),(0x2,0x0),(0x55,0x0),(-0x3,0x0),(-0x61,0x0),(0x5,0x0),(0x70,0x0),(-0x7,0x0),(-0x83,0x0),(0x9,0x0),(0x9b,0x0),(-0xb,0x0),(-0xb7,0x0),(0x0,0x0),(0x0,0x0),(-0x1,0x0),(-0x1,0x0),(0x1,0x0),(0x1,0x0),(-0x1,0x0),(-0x2,0x0),(0x1,0x0),(0x3,0x0),(-0x1,0x0),(-0x4,0x0),(0x0,0x0),(0x5,0x0),(0x0,0x0)]
theorem F248num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F248P n.val) (traceC F248M n.val)) (F248cent[0*15+n.val]!)=true := by decide +kernel
theorem F248num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F248P n.val) (traceC F248M n.val)) (F248cent[1*15+n.val]!)=true := by decide +kernel
theorem F248all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (123)-number (F248cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F248P F248M F248Pw F248Mw F248Pwi F248Mwi F248Pini F248Mini F248Ptrans F248Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F248num0 n
 · exact F248num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
