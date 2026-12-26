import SphericalDesigns.Terms954.F034P
import SphericalDesigns.Terms954.F034M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F034cent : Array (ℤ×ℤ) := #[(0x1d0,0x0),(0x1,0x0),(-0xed5,0x0),(-0x11,0x0),(0x10da,0x0),(0x1b,0x0),(-0x134a,0x0),(-0x1d,0x0),(0x164a,0x0),(0x10,0x0),(-0x19fb,0x0),(0x18,0x0),(0x1e82,0x0),(-0x6c,0x0),(-0x240f,0x0),(-0x1,0x0),(0x1,0x0),(0x6,0x0),(-0x22,0x0),(-0x3,0x0),(0x3f,0x0),(-0x2,0x0),(-0x62,0x0),(0xb,0x0),(0x8e,0x0),(-0x19,0x0),(-0xc2,0x0),(0x2d,0x0),(0x101,0x0),(-0x4b,0x0)]
theorem F034num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F034P n.val) (traceC F034M n.val)) (F034cent[0*15+n.val]!)=true := by decide +kernel
theorem F034num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F034P n.val) (traceC F034M n.val)) (F034cent[1*15+n.val]!)=true := by decide +kernel
theorem F034all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-91)-number (F034cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F034P F034M F034Pw F034Mw F034Pwi F034Mwi F034Pini F034Mini F034Ptrans F034Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F034num0 n
 · exact F034num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
