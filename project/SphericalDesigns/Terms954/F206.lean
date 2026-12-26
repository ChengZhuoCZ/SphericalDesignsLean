import SphericalDesigns.Terms954.F206P
import SphericalDesigns.Terms954.F206M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F206cent : Array (ℤ×ℤ) := #[(0x943,0x0),(0x2b,0x0),(-0x4be0,0x0),(-0x425,0x0),(0x55ba,0x0),(0x7d8,0x0),(-0x615c,0x0),(-0xc8f,0x0),(0x6f42,0x0),(0x12a4,0x0),(-0x7fdf,0x0),(-0x1a84,0x0),(0x93b8,0x0),(0x24be,0x0),(-0xab69,0x0),(-0x2b,0x0),(0x5,0x0),(0x162,0x0),(-0x70,0x0),(-0x19e,0x0),(0xcf,0x0),(0x1ed,0x0),(-0x143,0x0),(-0x259,0x0),(0x1ce,0x0),(0x2e9,0x0),(-0x272,0x0),(-0x3a5,0x0),(0x332,0x0),(0x49b,0x0)]
theorem F206num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F206P n.val) (traceC F206M n.val)) (F206cent[0*15+n.val]!)=true := by decide +kernel
theorem F206num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F206P n.val) (traceC F206M n.val)) (F206cent[1*15+n.val]!)=true := by decide +kernel
theorem F206all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (81)-number (F206cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F206P F206M F206Pw F206Mw F206Pwi F206Mwi F206Pini F206Mini F206Ptrans F206Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F206num0 n
 · exact F206num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
