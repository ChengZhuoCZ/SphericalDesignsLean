import SphericalDesigns.Terms954.F031P
import SphericalDesigns.Terms954.F031M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F031cent : Array (ℤ×ℤ) := #[(0x13f,0x0),(-0xe,0x0),(-0xa35,0x0),(0x14f,0x0),(0xb79,0x0),(-0x275,0x0),(-0xcec,0x0),(0x3e3,0x0),(0xe99,0x0),(-0x5ac,0x0),(-0x1089,0x0),(0x7e6,0x0),(0x12c6,0x0),(-0xaad,0x0),(-0x155a,0x0),(0xe,0x0),(0x0,0x0),(-0x70,0x0),(-0x7,0x0),(0x80,0x0),(0xd,0x0),(-0x93,0x0),(-0x14,0x0),(0xab,0x0),(0x1c,0x0),(-0xca,0x0),(-0x25,0x0),(0xf0,0x0),(0x2e,0x0),(-0x11f,0x0)]
theorem F031num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F031P n.val) (traceC F031M n.val)) (F031cent[0*15+n.val]!)=true := by decide +kernel
theorem F031num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F031P n.val) (traceC F031M n.val)) (F031cent[1*15+n.val]!)=true := by decide +kernel
theorem F031all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-94)-number (F031cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F031P F031M F031Pw F031Mw F031Pwi F031Mwi F031Pini F031Mini F031Ptrans F031Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F031num0 n
 · exact F031num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
