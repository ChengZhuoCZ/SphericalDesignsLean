import SphericalDesigns.Terms954.F189P
import SphericalDesigns.Terms954.F189M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F189cent : Array (ℤ×ℤ) := #[(0x10f7,0x0),(0x9b3,0x0),(-0x8a54,0x0),(-0xee39,0x0),(0x7d4f,0x0),(0x1baf1,0x0),(-0x5993,0x0),(-0x2b2cc,0x0),(0x1242,0x0),(0x3db80,0x0),(0x63d8,0x0),(-0x53b3a,0x0),(-0x1169a,0x0),(0x6d86e,0x0),(0x21721,0x0),(-0x9b2,0x0),(-0x9d,0x0),(0x4f63,0x0),(0xf0f,0x0),(-0x5816,0x0),(-0x1c1f,0x0),(0x614c,0x0),(0x2c27,0x0),(-0x6ad1,0x0),(-0x3fbc,0x0),(0x7478,0x0),(0x578a,0x0),(-0x7e05,0x0),(-0x7461,0x0),(0x8721,0x0)]
theorem F189num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F189P n.val) (traceC F189M n.val)) (F189cent[0*15+n.val]!)=true := by decide +kernel
theorem F189num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F189P n.val) (traceC F189M n.val)) (F189cent[1*15+n.val]!)=true := by decide +kernel
theorem F189all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (64)-number (F189cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F189P F189M F189Pw F189Mw F189Pwi F189Mwi F189Pini F189Mini F189Ptrans F189Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F189num0 n
 · exact F189num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
