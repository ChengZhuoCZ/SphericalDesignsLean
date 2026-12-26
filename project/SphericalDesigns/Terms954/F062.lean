import SphericalDesigns.Terms954.F062P
import SphericalDesigns.Terms954.F062M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F062cent : Array (ℤ×ℤ) := #[(-0x55e0,0x0),(0xd94,0x0),(0x2be90,0x0),(-0x14d8a,0x0),(-0x2f0da,0x0),(0x26d0b,0x0),(0x31147,0x0),(-0x3caac,0x0),(-0x3122e,0x0),(0x56ffb,0x0),(0x2e7b9,0x0),(-0x767b1,0x0),(-0x28303,0x0),(0x9bda5,0x0),(0x1d161,0x0),(-0xd93,0x0),(0xb0,0x0),(0x6f2b,0x0),(-0x10ea,0x0),(-0x7be0,0x0),(0x1f9f,0x0),(0x89bc,0x0),(-0x31bc,0x0),(-0x98b2,0x0),(0x47f8,0x0),(0xa8b8,0x0),(-0x632d,0x0),(-0xb9b8,0x0),(0x845d,0x0),(0xcb86,0x0)]
theorem F062num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F062P n.val) (traceC F062M n.val)) (F062cent[0*15+n.val]!)=true := by decide +kernel
theorem F062num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F062P n.val) (traceC F062M n.val)) (F062cent[1*15+n.val]!)=true := by decide +kernel
theorem F062all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-63)-number (F062cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F062P F062M F062Pw F062Mw F062Pwi F062Mwi F062Pini F062Mini F062Ptrans F062Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F062num0 n
 · exact F062num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
