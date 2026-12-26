import SphericalDesigns.Terms954.F015P
import SphericalDesigns.Terms954.F015M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F015cent : Array (ℤ×ℤ) := #[(0xf,0x0),(0x2,0x0),(-0x7e,0x0),(-0x2b,0x0),(0x92,0x0),(0x50,0x0),(-0xad,0x0),(-0x7e,0x0),(0xd0,0x0),(0xb5,0x0),(-0x100,0x0),(-0xf7,0x0),(0x13e,0x0),(0x147,0x0),(-0x18e,0x0),(-0x2,0x0),(0x0,0x0),(0xe,0x0),(-0x3,0x0),(-0x10,0x0),(0x5,0x0),(0x12,0x0),(-0x8,0x0),(-0x14,0x0),(0xc,0x0),(0x17,0x0),(-0x11,0x0),(-0x19,0x0),(0x16,0x0),(0x1c,0x0)]
theorem F015num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F015P n.val) (traceC F015M n.val)) (F015cent[0*15+n.val]!)=true := by decide +kernel
theorem F015num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F015P n.val) (traceC F015M n.val)) (F015cent[1*15+n.val]!)=true := by decide +kernel
theorem F015all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-110)-number (F015cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F015P F015M F015Pw F015Mw F015Pwi F015Mwi F015Pini F015Mini F015Ptrans F015Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F015num0 n
 · exact F015num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
