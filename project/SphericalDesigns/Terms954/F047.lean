import SphericalDesigns.Terms954.F047P
import SphericalDesigns.Terms954.F047M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F047cent : Array (ℤ×ℤ) := #[(-0x803,0x0),(-0x64,0x0),(0x41a6,0x0),(0x9a2,0x0),(-0x4b9c,0x0),(-0x11d7,0x0),(0x5852,0x0),(0x1ba9,0x0),(-0x68da,0x0),(-0x2732,0x0),(0x7e2d,0x0),(0x3489,0x0),(-0x9978,0x0),(-0x43b5,0x0),(0xbc2c,0x0),(0x64,0x0),(-0xc,0x0),(-0x335,0x0),(0x11d,0x0),(0x385,0x0),(-0x214,0x0),(-0x3d1,0x0),(0x343,0x0),(0x413,0x0),(-0x4b5,0x0),(-0x444,0x0),(0x677,0x0),(0x45c,0x0),(-0x897,0x0),(-0x451,0x0)]
theorem F047num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F047P n.val) (traceC F047M n.val)) (F047cent[0*15+n.val]!)=true := by decide +kernel
theorem F047num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F047P n.val) (traceC F047M n.val)) (F047cent[1*15+n.val]!)=true := by decide +kernel
theorem F047all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-78)-number (F047cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F047P F047M F047Pw F047Mw F047Pwi F047Mwi F047Pini F047Mini F047Ptrans F047Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F047num0 n
 · exact F047num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
