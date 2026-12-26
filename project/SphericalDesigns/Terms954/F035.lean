import SphericalDesigns.Terms954.F035P
import SphericalDesigns.Terms954.F035M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F035cent : Array (ℤ×ℤ) := #[(0x1b1,0x0),(0xa,0x0),(-0xddc,0x0),(-0xf4,0x0),(0xfd4,0x0),(0x1c2,0x0),(-0x1244,0x0),(-0x2b5,0x0),(0x1556,0x0),(0x3ce,0x0),(-0x1932,0x0),(-0x50b,0x0),(0x1e07,0x0),(0x666,0x0),(-0x240f,0x0),(-0xa,0x0),(0x2,0x0),(0x51,0x0),(-0x2b,0x0),(-0x58,0x0),(0x4f,0x0),(0x5e,0x0),(-0x7d,0x0),(-0x61,0x0),(0xb4,0x0),(0x61,0x0),(-0xf8,0x0),(-0x5d,0x0),(0x14a,0x0),(0x52,0x0)]
theorem F035num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F035P n.val) (traceC F035M n.val)) (F035cent[0*15+n.val]!)=true := by decide +kernel
theorem F035num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F035P n.val) (traceC F035M n.val)) (F035cent[1*15+n.val]!)=true := by decide +kernel
theorem F035all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-90)-number (F035cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F035P F035M F035Pw F035Mw F035Pwi F035Mwi F035Pini F035Mini F035Ptrans F035Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F035num0 n
 · exact F035num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
