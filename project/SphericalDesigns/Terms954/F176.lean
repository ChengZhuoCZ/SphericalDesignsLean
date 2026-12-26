import SphericalDesigns.Terms954.F176P
import SphericalDesigns.Terms954.F176M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F176cent : Array (ℤ×ℤ) := #[(-0x179dd,0x0),(-0xb208,0x0),(0xc083b,0x0),(0x111502,0x0),(-0xacf85,0x0),(-0x1f9f8a,0x0),(0x78e9c,0x0),(0x30fc5b,0x0),(-0x127d6,0x0),(-0x4555e0,0x0),(-0x94fd5,0x0),(0x5ccd4f,0x0),(0x18f07f,0x0),(-0x776ff8,0x0),(-0x2f0552,0x0),(0xb1f9,0x0),(0xe1f,0x0),(-0x5b0b4,0x0),(-0x15ae4,0x0),(0x63b10,0x0),(0x284a6,0x0),(-0x6bd39,0x0),(-0x3ec8d,0x0),(0x72aa6,0x0),(0x59a5d,0x0),(-0x77971,0x0),(-0x79677,0x0),(0x79d68,0x0),(0x9e998,0x0),(-0x787ac,0x0)]
theorem F176num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F176P n.val) (traceC F176M n.val)) (F176cent[0*15+n.val]!)=true := by decide +kernel
theorem F176num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F176P n.val) (traceC F176M n.val)) (F176cent[1*15+n.val]!)=true := by decide +kernel
theorem F176all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (51)-number (F176cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F176P F176M F176Pw F176Mw F176Pwi F176Mwi F176Pini F176Mini F176Ptrans F176Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F176num0 n
 · exact F176num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
