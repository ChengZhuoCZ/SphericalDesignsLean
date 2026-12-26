import SphericalDesigns.Terms954.F087P
import SphericalDesigns.Terms954.F087M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F087cent : Array (ℤ×ℤ) := #[(0x28ca29c,0x0),(-0x19892e,0x0),(-0x14dfab58,0x0),(0x2735338,0x0),(0x1732bfcd,0x0),(-0x48ff8a1,0x0),(-0x19b09fb9,0x0),(0x7214995,0x0),(0x1c513fb5,0x0),(-0xa3933c7,0x0),(-0x1f10234d,0x0),(0xdebfcbc,0x0),(0x21e6e2f9,0x0),(-0x1250549c,0x0),(-0x24ccc1fc,0x0),(0x1988c1,0x0),(-0xcf02,0x0),(-0xd114d5,0x0),(0x13dd79,0x0),(0xe8ec7a,0x0),(-0x250205,0x0),(-0x102e7fc,0x0),(0x39e3ad,0x0),(0x11ef4e6,0x0),(-0x531e13,0x0),(-0x13d1ac0,0x0),(0x716313,0x0),(0x15d58b8,0x0),(-0x957cc9,0x0),(-0x17fa33d,0x0)]
theorem F087num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F087P n.val) (traceC F087M n.val)) (F087cent[0*15+n.val]!)=true := by decide +kernel
theorem F087num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F087P n.val) (traceC F087M n.val)) (F087cent[1*15+n.val]!)=true := by decide +kernel
theorem F087all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-38)-number (F087cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F087P F087M F087Pw F087Mw F087Pwi F087Mwi F087Pini F087Mini F087Ptrans F087Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F087num0 n
 · exact F087num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
