import SphericalDesigns.Terms954.F180P
import SphericalDesigns.Terms954.F180M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F180cent : Array (ℤ×ℤ) := #[(0x48a0e,0x0),(0x53b,0x0),(-0x252f43,0x0),(-0x80ca,0x0),(0x2a2d1a,0x0),(0x1051c,0x0),(-0x302b81,0x0),(-0x1cb53,0x0),(0x377811,0x0),(0x2fd18,0x0),(-0x4054f7,0x0),(-0x4d02a,0x0),(0x4b0d6b,0x0),(0x78b6b,0x0),(-0x57f5f3,0x0),(-0x541,0x0),(0x318,0x0),(0x2b48,0x0),(-0x4bfe,0x0),(-0x3d04,0x0),(0x8ca3,0x0),(0x59d5,0x0),(-0xd9bc,0x0),(-0x8739,0x0),(0x133f1,0x0),(0xc9c3,0x0),(-0x19bb8,0x0),(-0x126eb,0x0),(0x21123,0x0),(0x1a524,0x0)]
theorem F180num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F180P n.val) (traceC F180M n.val)) (F180cent[0*15+n.val]!)=true := by decide +kernel
theorem F180num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F180P n.val) (traceC F180M n.val)) (F180cent[1*15+n.val]!)=true := by decide +kernel
theorem F180all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (55)-number (F180cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F180P F180M F180Pw F180Mw F180Pwi F180Mwi F180Pini F180Mini F180Ptrans F180Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F180num0 n
 · exact F180num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
