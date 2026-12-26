import SphericalDesigns.Terms954.F236P
import SphericalDesigns.Terms954.F236M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F236cent : Array (ℤ×ℤ) := #[(-0x18,0x0),(0x1,0x0),(0xc2,0x0),(-0x1b,0x0),(-0xdf,0x0),(0x31,0x0),(0x102,0x0),(-0x4d,0x0),(-0x130,0x0),(0x6e,0x0),(0x16a,0x0),(-0x96,0x0),(-0x1b3,0x0),(0xc4,0x0),(0x210,0x0),(-0x1,0x0),(0x0,0x0),(0x9,0x0),(0x3,0x0),(-0xa,0x0),(-0x5,0x0),(0xb,0x0),(0x8,0x0),(-0xc,0x0),(-0xc,0x0),(0xd,0x0),(0x10,0x0),(-0xe,0x0),(-0x15,0x0),(0xf,0x0)]
theorem F236num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F236P n.val) (traceC F236M n.val)) (F236cent[0*15+n.val]!)=true := by decide +kernel
theorem F236num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F236P n.val) (traceC F236M n.val)) (F236cent[1*15+n.val]!)=true := by decide +kernel
theorem F236all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (111)-number (F236cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F236P F236M F236Pw F236Mw F236Pwi F236Mwi F236Pini F236Mini F236Ptrans F236Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F236num0 n
 · exact F236num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
