import SphericalDesigns.Terms954.F068P
import SphericalDesigns.Terms954.F068M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F068cent : Array (ℤ×ℤ) := #[(-0x3b0cb,0x0),(0x1ac9,0x0),(0x1e39c6,0x0),(-0x29227,0x0),(-0x21f54c,0x0),(0x4d5ea,0x0),(0x263c1f,0x0),(-0x7acbb,0x0),(-0x2b295d,0x0),(0xb3fb3,0x0),(0x30d4a8,0x0),(-0xfc11b,0x0),(-0x3756f0,0x0),(0x156f65,0x0),(0x3ec9bb,0x0),(-0x1acc,0x0),(-0xc8,0x0),(0xdb91,0x0),(0x1338,0x0),(-0xfc22,0x0),(-0x2328,0x0),(0x12531,0x0),(0x356f,0x0),(-0x159e3,0x0),(-0x4979,0x0),(0x19ce3,0x0),(0x5e6e,0x0),(-0x1f153,0x0),(-0x7308,0x0),(0x25ad2,0x0)]
theorem F068num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F068P n.val) (traceC F068M n.val)) (F068cent[0*15+n.val]!)=true := by decide +kernel
theorem F068num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F068P n.val) (traceC F068M n.val)) (F068cent[1*15+n.val]!)=true := by decide +kernel
theorem F068all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-57)-number (F068cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F068P F068M F068Pw F068Mw F068Pwi F068Mwi F068Pini F068Mini F068Ptrans F068Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F068num0 n
 · exact F068num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
