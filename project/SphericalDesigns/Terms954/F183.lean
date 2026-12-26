import SphericalDesigns.Terms954.F183P
import SphericalDesigns.Terms954.F183M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F183cent : Array (ℤ×ℤ) := #[(0x3082d,0x0),(0x1d52,0x0),(-0x18d44a,0x0),(-0x2d071,0x0),(0x1bcbd6,0x0),(0x54678,0x0),(-0x1f20a5,0x0),(-0x8546b,0x0),(0x22ddee,0x0),(0xc1f10,0x0),(-0x270db7,0x0),(-0x10d2bb,0x0),(0x2bb91e,0x0),(0x16a56d,0x0),(-0x30e767,0x0),(-0x1d54,0x0),(0x1d,0x0),(0xf045,0x0),(-0x2ce,0x0),(-0x11125,0x0),(0x4b3,0x0),(0x13906,0x0),(-0x616,0x0),(-0x16a25,0x0),(0x61e,0x0),(0x1a671,0x0),(-0x3a9,0x0),(-0x1f024,0x0),(-0x2d2,0x0),(0x249cc,0x0)]
theorem F183num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F183P n.val) (traceC F183M n.val)) (F183cent[0*15+n.val]!)=true := by decide +kernel
theorem F183num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F183P n.val) (traceC F183M n.val)) (F183cent[1*15+n.val]!)=true := by decide +kernel
theorem F183all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (58)-number (F183cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F183P F183M F183Pw F183Mw F183Pwi F183Mwi F183Pini F183Mini F183Ptrans F183Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F183num0 n
 · exact F183num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
