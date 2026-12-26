import SphericalDesigns.Terms954.F013P
import SphericalDesigns.Terms954.F013M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F013cent : Array (ℤ×ℤ) := #[(0x1c,0x0),(0x0,0x0),(-0xe7,0x0),(-0xb,0x0),(0x108,0x0),(0x15,0x0),(-0x12f,0x0),(-0x20,0x0),(0x160,0x0),(0x2d,0x0),(-0x19d,0x0),(-0x3b,0x0),(0x1e9,0x0),(0x4c,0x0),(-0x248,0x0),(0x0,0x0),(0x0,0x0),(0x4,0x0),(-0x2,0x0),(-0x4,0x0),(0x5,0x0),(0x4,0x0),(-0x7,0x0),(-0x4,0x0),(0xa,0x0),(0x4,0x0),(-0xe,0x0),(-0x4,0x0),(0x13,0x0),(0x4,0x0)]
theorem F013num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F013P n.val) (traceC F013M n.val)) (F013cent[0*15+n.val]!)=true := by decide +kernel
theorem F013num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F013P n.val) (traceC F013M n.val)) (F013cent[1*15+n.val]!)=true := by decide +kernel
theorem F013all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-112)-number (F013cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F013P F013M F013Pw F013Mw F013Pwi F013Mwi F013Pini F013Mini F013Ptrans F013Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F013num0 n
 · exact F013num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
