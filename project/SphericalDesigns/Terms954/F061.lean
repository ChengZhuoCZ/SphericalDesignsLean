import SphericalDesigns.Terms954.F061P
import SphericalDesigns.Terms954.F061M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F061cent : Array (ℤ×ℤ) := #[(-0x10f7,0x0),(0x9b3,0x0),(0x8a54,0x0),(-0xee39,0x0),(-0x7d4f,0x0),(0x1baf1,0x0),(0x5993,0x0),(-0x2b2cc,0x0),(-0x1242,0x0),(0x3db80,0x0),(-0x63d8,0x0),(-0x53b3a,0x0),(0x1169a,0x0),(0x6d86e,0x0),(-0x21721,0x0),(-0x9b2,0x0),(0x9d,0x0),(0x4f63,0x0),(-0xf0f,0x0),(-0x5816,0x0),(0x1c1f,0x0),(0x614c,0x0),(-0x2c27,0x0),(-0x6ad1,0x0),(0x3fbc,0x0),(0x7478,0x0),(-0x578a,0x0),(-0x7e05,0x0),(0x7461,0x0),(0x8721,0x0)]
theorem F061num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F061P n.val) (traceC F061M n.val)) (F061cent[0*15+n.val]!)=true := by decide +kernel
theorem F061num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F061P n.val) (traceC F061M n.val)) (F061cent[1*15+n.val]!)=true := by decide +kernel
theorem F061all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-64)-number (F061cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F061P F061M F061Pw F061Mw F061Pwi F061Mwi F061Pini F061Mini F061Ptrans F061Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F061num0 n
 · exact F061num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
