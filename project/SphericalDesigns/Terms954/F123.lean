import SphericalDesigns.Terms954.F123P
import SphericalDesigns.Terms954.F123M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F123cent : Array (ℤ×ℤ) := #[(0x4fc67ad5a,0x0),(-0x6d81ee9f,0x0),(-0x28c22f5325,0x0),(0xa7d9ed99e,0x0),(0x2a268980ee,0x0),(-0x1219820602,0x0),(-0x29fb5e895a,0x0),(0x1947d4ef18,0x0),(0x2835f62c7d,0x0),(-0x1f3775f80f,0x0),(-0x25d5e0628d,0x0),(0x2409057adc,0x0),(0x2374482ea3,0x0),(-0x2818e8ab32,0x0),(-0x2150b97cf5,0x0),(0x6d1f94c4,0x0),(-0x1242b728,0x0),(-0x378ff8a53,0x0),(0x1bf0d5061,0x0),(0x3053b1298,0x0),(-0x2c4efbdb2,0x0),(-0x233fbaf49,0x0),(0x362e26a70,0x0),(0x12e4651d2,0x0),(-0x37709dc24,0x0),(-0x5aa235e3,0x0),(0x3486f3691,0x0),(-0x3c2af71b,0x0),(-0x303c1359f,0x0),(0xa3ac0dc9,0x0)]
theorem F123num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F123P n.val) (traceC F123M n.val)) (F123cent[0*15+n.val]!)=true := by decide +kernel
theorem F123num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F123P n.val) (traceC F123M n.val)) (F123cent[1*15+n.val]!)=true := by decide +kernel
theorem F123all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-2)-number (F123cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F123P F123M F123Pw F123Mw F123Pwi F123Mwi F123Pini F123Mini F123Ptrans F123Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F123num0 n
 · exact F123num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
