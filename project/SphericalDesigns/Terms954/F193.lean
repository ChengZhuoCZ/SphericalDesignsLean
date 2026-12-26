import SphericalDesigns.Terms954.F193P
import SphericalDesigns.Terms954.F193M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F193cent : Array (ℤ×ℤ) := #[(-0x4d9a,0x0),(-0x25,0x0),(0x27bb6,0x0),(0x38f,0x0),(-0x2d1a5,0x0),(-0x7ce,0x0),(0x33947,0x0),(0xf06,0x0),(-0x3b830,0x0),(-0x1b70,0x0),(0x45354,0x0),(0x2ff6,0x0),(-0x51081,0x0),(-0x5081,0x0),(0x5f680,0x0),(0x25,0x0),(-0x38,0x0),(-0x135,0x0),(0x562,0x0),(0x20c,0x0),(-0xa02,0x0),(-0x37f,0x0),(0xf9a,0x0),(0x5db,0x0),(-0x164b,0x0),(-0x968,0x0),(0x1e37,0x0),(0xe7c,0x0),(-0x2781,0x0),(-0x1581,0x0)]
theorem F193num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F193P n.val) (traceC F193M n.val)) (F193cent[0*15+n.val]!)=true := by decide +kernel
theorem F193num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F193P n.val) (traceC F193M n.val)) (F193cent[1*15+n.val]!)=true := by decide +kernel
theorem F193all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (68)-number (F193cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F193P F193M F193Pw F193Mw F193Pwi F193Mwi F193Pini F193Mini F193Ptrans F193Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F193num0 n
 · exact F193num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
