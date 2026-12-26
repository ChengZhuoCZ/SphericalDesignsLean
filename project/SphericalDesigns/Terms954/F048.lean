import SphericalDesigns.Terms954.F048P
import SphericalDesigns.Terms954.F048M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F048cent : Array (ℤ×ℤ) := #[(-0x4d5,0x0),(-0xaf,0x0),(0x27a3,0x0),(0x10d5,0x0),(-0x2ee3,0x0),(-0x1f4b,0x0),(0x38d4,0x0),(0x30cb,0x0),(-0x46ac,0x0),(-0x45ba,0x0),(0x5980,0x0),(0x5e85,0x0),(-0x72a6,0x0),(-0x7b9b,0x0),(0x93c4,0x0),(0xaf,0x0),(-0xe,0x0),(-0x59c,0x0),(0x14e,0x0),(0x639,0x0),(-0x26f,0x0),(-0x6de,0x0),(0x3d4,0x0),(0x788,0x0),(-0x58a,0x0),(-0x833,0x0),(0x7a0,0x0),(0x8d9,0x0),(-0xa2c,0x0),(-0x974,0x0)]
theorem F048num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F048P n.val) (traceC F048M n.val)) (F048cent[0*15+n.val]!)=true := by decide +kernel
theorem F048num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F048P n.val) (traceC F048M n.val)) (F048cent[1*15+n.val]!)=true := by decide +kernel
theorem F048all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-77)-number (F048cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F048P F048M F048Pw F048Mw F048Pwi F048Mwi F048Pini F048Mini F048Ptrans F048Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F048num0 n
 · exact F048num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
