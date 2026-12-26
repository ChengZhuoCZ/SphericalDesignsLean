import SphericalDesigns.Terms954.F212P
import SphericalDesigns.Terms954.F212M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F212cent : Array (ℤ×ℤ) := #[(0x3c,0x0),(0x2f,0x0),(-0x1e8,0x0),(-0x47e,0x0),(0x1b9,0x0),(0x862,0x0),(-0x138,0x0),(-0xd25,0x0),(0x37,0x0),(0x12f0,0x0),(0x176,0x0),(-0x19f3,0x0),(-0x404,0x0),(0x2263,0x0),(0x7ba,0x0),(-0x2f,0x0),(-0x2,0x0),(0x17f,0x0),(0x36,0x0),(-0x1ae,0x0),(-0x65,0x0),(0x1e3,0x0),(0x9f,0x0),(-0x21f,0x0),(-0xe7,0x0),(0x263,0x0),(0x141,0x0),(-0x2b0,0x0),(-0x1b1,0x0),(0x307,0x0)]
theorem F212num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F212P n.val) (traceC F212M n.val)) (F212cent[0*15+n.val]!)=true := by decide +kernel
theorem F212num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F212P n.val) (traceC F212M n.val)) (F212cent[1*15+n.val]!)=true := by decide +kernel
theorem F212all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (87)-number (F212cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F212P F212M F212Pw F212Mw F212Pwi F212Mwi F212Pini F212Mini F212Ptrans F212Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F212num0 n
 · exact F212num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
