import SphericalDesigns.Terms954.F076P
import SphericalDesigns.Terms954.F076M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F076cent : Array (ℤ×ℤ) := #[(0xe8186,0x0),(-0x19453,0x0),(-0x76b1a6,0x0),(0x26cc14,0x0),(0x80254e,0x0),(-0x47ff0f,0x0),(-0x876a81,0x0),(0x6ff1a5,0x0),(0x8ab4c0,0x0),(-0x9f5324,0x0),(-0x88916d,0x0),(0xd6d642,0x0),(0x7f3ffe,0x0),(-0x117236a,0x0),(-0x6ca62d,0x0),(0x1943c,0x0),(-0x18ad,0x0),(-0xced3e,0x0),(0x25e2d,0x0),(0xe4227,0x0),(-0x46763,0x0),(-0xf9a8d,0x0),(0x6def4,0x0),(0x10e57a,0x0),(-0x9d408,0x0),(-0x121605,0x0),(0xd575b,0x0),(0x131c04,0x0),(-0x117b05,0x0),(-0x13e369,0x0)]
theorem F076num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F076P n.val) (traceC F076M n.val)) (F076cent[0*15+n.val]!)=true := by decide +kernel
theorem F076num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F076P n.val) (traceC F076M n.val)) (F076cent[1*15+n.val]!)=true := by decide +kernel
theorem F076all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-49)-number (F076cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F076P F076M F076Pw F076Mw F076Pwi F076Mwi F076Pini F076Mini F076Ptrans F076Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F076num0 n
 · exact F076num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
