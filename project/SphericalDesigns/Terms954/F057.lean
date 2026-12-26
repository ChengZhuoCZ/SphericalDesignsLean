import SphericalDesigns.Terms954.F057P
import SphericalDesigns.Terms954.F057M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F057cent : Array (ℤ×ℤ) := #[(0x4d9a,0x0),(-0x25,0x0),(-0x27bb6,0x0),(0x38f,0x0),(0x2d1a5,0x0),(-0x7ce,0x0),(-0x33947,0x0),(0xf06,0x0),(0x3b830,0x0),(-0x1b70,0x0),(-0x45354,0x0),(0x2ff6,0x0),(0x51081,0x0),(-0x5081,0x0),(-0x5f680,0x0),(0x25,0x0),(0x38,0x0),(-0x135,0x0),(-0x562,0x0),(0x20c,0x0),(0xa02,0x0),(-0x37f,0x0),(-0xf9a,0x0),(0x5db,0x0),(0x164b,0x0),(-0x968,0x0),(-0x1e37,0x0),(0xe7c,0x0),(0x2781,0x0),(-0x1581,0x0)]
theorem F057num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F057P n.val) (traceC F057M n.val)) (F057cent[0*15+n.val]!)=true := by decide +kernel
theorem F057num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F057P n.val) (traceC F057M n.val)) (F057cent[1*15+n.val]!)=true := by decide +kernel
theorem F057all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-68)-number (F057cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F057P F057M F057Pw F057Mw F057Pwi F057Mwi F057Pini F057Mini F057Ptrans F057Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F057num0 n
 · exact F057num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
