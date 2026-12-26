import SphericalDesigns.Terms954.F038P
import SphericalDesigns.Terms954.F038M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F038cent : Array (ℤ×ℤ) := #[(-0x3c,0x0),(0x2f,0x0),(0x1e8,0x0),(-0x47e,0x0),(-0x1b9,0x0),(0x862,0x0),(0x138,0x0),(-0xd25,0x0),(-0x37,0x0),(0x12f0,0x0),(-0x176,0x0),(-0x19f3,0x0),(0x404,0x0),(0x2263,0x0),(-0x7ba,0x0),(-0x2f,0x0),(0x2,0x0),(0x17f,0x0),(-0x36,0x0),(-0x1ae,0x0),(0x65,0x0),(0x1e3,0x0),(-0x9f,0x0),(-0x21f,0x0),(0xe7,0x0),(0x263,0x0),(-0x141,0x0),(-0x2b0,0x0),(0x1b1,0x0),(0x307,0x0)]
theorem F038num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F038P n.val) (traceC F038M n.val)) (F038cent[0*15+n.val]!)=true := by decide +kernel
theorem F038num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F038P n.val) (traceC F038M n.val)) (F038cent[1*15+n.val]!)=true := by decide +kernel
theorem F038all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-87)-number (F038cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F038P F038M F038Pw F038Mw F038Pwi F038Mwi F038Pini F038Mini F038Ptrans F038Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F038num0 n
 · exact F038num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
