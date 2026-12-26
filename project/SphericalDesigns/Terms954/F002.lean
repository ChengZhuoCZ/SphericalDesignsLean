import SphericalDesigns.Terms954.F002P
import SphericalDesigns.Terms954.F002M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F002cent : Array (ℤ×ℤ) := #[(-0x9,0x0),(0x0,0x0),(0x4a,0x0),(0x2,0x0),(-0x55,0x0),(-0x3,0x0),(0x61,0x0),(0x5,0x0),(-0x70,0x0),(-0x7,0x0),(0x83,0x0),(0x9,0x0),(-0x9b,0x0),(-0xb,0x0),(0xb7,0x0),(0x0,0x0),(0x0,0x0),(-0x1,0x0),(0x1,0x0),(0x1,0x0),(-0x1,0x0),(-0x1,0x0),(0x2,0x0),(0x1,0x0),(-0x3,0x0),(-0x1,0x0),(0x4,0x0),(0x0,0x0),(-0x5,0x0),(0x0,0x0)]
theorem F002num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F002P n.val) (traceC F002M n.val)) (F002cent[0*15+n.val]!)=true := by decide +kernel
theorem F002num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F002P n.val) (traceC F002M n.val)) (F002cent[1*15+n.val]!)=true := by decide +kernel
theorem F002all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-123)-number (F002cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F002P F002M F002Pw F002Mw F002Pwi F002Mwi F002Pini F002Mini F002Ptrans F002Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F002num0 n
 · exact F002num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
