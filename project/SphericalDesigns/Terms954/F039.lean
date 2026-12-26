import SphericalDesigns.Terms954.F039P
import SphericalDesigns.Terms954.F039M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F039cent : Array (ℤ×ℤ) := #[(-0x177,0x0),(0x3b,0x0),(0xc00,0x0),(-0x5ae,0x0),(-0xd10,0x0),(0xa9c,0x0),(0xdfd,0x0),(-0x10aa,0x0),(-0xea1,0x0),(0x1812,0x0),(0xeda,0x0),(-0x2117,0x0),(-0xe79,0x0),(0x2c0b,0x0),(0xd46,0x0),(-0x3b,0x0),(0x2,0x0),(0x1e5,0x0),(-0x2f,0x0),(-0x221,0x0),(0x59,0x0),(0x268,0x0),(-0x8d,0x0),(-0x2b9,0x0),(0xce,0x0),(0x319,0x0),(-0x120,0x0),(-0x388,0x0),(0x187,0x0),(0x40a,0x0)]
theorem F039num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F039P n.val) (traceC F039M n.val)) (F039cent[0*15+n.val]!)=true := by decide +kernel
theorem F039num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F039P n.val) (traceC F039M n.val)) (F039cent[1*15+n.val]!)=true := by decide +kernel
theorem F039all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-86)-number (F039cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F039P F039M F039Pw F039Mw F039Pwi F039Mwi F039Pini F039Mini F039Ptrans F039Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F039num0 n
 · exact F039num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
