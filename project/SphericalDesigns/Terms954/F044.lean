import SphericalDesigns.Terms954.F044P
import SphericalDesigns.Terms954.F044M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F044cent : Array (ℤ×ℤ) := #[(-0x943,0x0),(0x2b,0x0),(0x4be0,0x0),(-0x425,0x0),(-0x55ba,0x0),(0x7d8,0x0),(0x615c,0x0),(-0xc8f,0x0),(-0x6f42,0x0),(0x12a4,0x0),(0x7fdf,0x0),(-0x1a84,0x0),(-0x93b8,0x0),(0x24be,0x0),(0xab69,0x0),(-0x2b,0x0),(-0x5,0x0),(0x162,0x0),(0x70,0x0),(-0x19e,0x0),(-0xcf,0x0),(0x1ed,0x0),(0x143,0x0),(-0x259,0x0),(-0x1ce,0x0),(0x2e9,0x0),(0x272,0x0),(-0x3a5,0x0),(-0x332,0x0),(0x49b,0x0)]
theorem F044num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F044P n.val) (traceC F044M n.val)) (F044cent[0*15+n.val]!)=true := by decide +kernel
theorem F044num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F044P n.val) (traceC F044M n.val)) (F044cent[1*15+n.val]!)=true := by decide +kernel
theorem F044all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-81)-number (F044cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F044P F044M F044Pw F044Mw F044Pwi F044Mwi F044Pini F044Mini F044Ptrans F044Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F044num0 n
 · exact F044num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
