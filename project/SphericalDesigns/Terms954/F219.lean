import SphericalDesigns.Terms954.F219P
import SphericalDesigns.Terms954.F219M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F219cent : Array (ℤ×ℤ) := #[(-0x13f,0x0),(-0xe,0x0),(0xa35,0x0),(0x14f,0x0),(-0xb79,0x0),(-0x275,0x0),(0xcec,0x0),(0x3e3,0x0),(-0xe99,0x0),(-0x5ac,0x0),(0x1089,0x0),(0x7e6,0x0),(-0x12c6,0x0),(-0xaad,0x0),(0x155a,0x0),(0xe,0x0),(0x0,0x0),(-0x70,0x0),(0x7,0x0),(0x80,0x0),(-0xd,0x0),(-0x93,0x0),(0x14,0x0),(0xab,0x0),(-0x1c,0x0),(-0xca,0x0),(0x25,0x0),(0xf0,0x0),(-0x2e,0x0),(-0x11f,0x0)]
theorem F219num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F219P n.val) (traceC F219M n.val)) (F219cent[0*15+n.val]!)=true := by decide +kernel
theorem F219num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F219P n.val) (traceC F219M n.val)) (F219cent[1*15+n.val]!)=true := by decide +kernel
theorem F219all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (94)-number (F219cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F219P F219M F219Pw F219Mw F219Pwi F219Mwi F219Pini F219Mini F219Ptrans F219Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F219num0 n
 · exact F219num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
