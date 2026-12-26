import SphericalDesigns.Terms954.F053P
import SphericalDesigns.Terms954.F053M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F053cent : Array (ℤ×ℤ) := #[(0x279b,0x0),(-0x222,0x0),(-0x14450,0x0),(0x3467,0x0),(0x16a21,0x0),(-0x621b,0x0),(-0x193ea,0x0),(0x9aa0,0x0),(0x1c1d5,0x0),(-0xe06f,0x0),(-0x1f406,0x0),(0x1367d,0x0),(0x22a83,0x0),(-0x1a064,0x0),(-0x2651c,0x0),(0x222,0x0),(-0x4,0x0),(-0x1179,0x0),(0x56,0x0),(0x13cb,0x0),(-0xa8,0x0),(-0x1690,0x0),(0x119,0x0),(0x19eb,0x0),(-0x1b7,0x0),(-0x1dfb,0x0),(0x299,0x0),(0x22e5,0x0),(-0x3d8,0x0),(-0x28d1,0x0)]
theorem F053num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F053P n.val) (traceC F053M n.val)) (F053cent[0*15+n.val]!)=true := by decide +kernel
theorem F053num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F053P n.val) (traceC F053M n.val)) (F053cent[1*15+n.val]!)=true := by decide +kernel
theorem F053all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-72)-number (F053cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F053P F053M F053Pw F053Mw F053Pwi F053Mwi F053Pini F053Mini F053Ptrans F053Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F053num0 n
 · exact F053num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
