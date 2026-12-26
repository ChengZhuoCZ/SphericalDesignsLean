import SphericalDesigns.Terms954.F122P
import SphericalDesigns.Terms954.F122M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F122cent : Array (ℤ×ℤ) := #[(0x349be0375,0x0),(-0x30fc294c,0x0),(-0x1ae7abba1f,0x0),(0x4b282d1de,0x0),(0x1d14c241b6,0x0),(-0x878cfabd2,0x0),(-0x1ee23a8976,0x0),(0xc9e7f5fb4,0x0),(0x201d9e6799,0x0),(-0x10eb26016f,0x0),(-0x20d524472e,0x0),(0x1537f4282e,0x0),(0x21266841c4,0x0),(-0x1970162a1a,0x0),(-0x2134729e5f,0x0),(0x30e8c63b,0x0),(-0x566d9d7,0x0),(-0x18f9ca92d,0x0),(0x84807613,0x0),(0x19364c0f8,0x0),(-0xe6b09397,0x0),(-0x17f3b4013,0x0),(0x1453e08bb,0x0),(0x14eb72708,0x0),(-0x192a0a46b,0x0),(-0x10b7eb4ab,0x0),(0x1c8fc9a1a,0x0),(0xc0ff0150,0x0),(-0x1e9152fc9,0x0),(-0x786242fd,0x0)]
theorem F122num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F122P n.val) (traceC F122M n.val)) (F122cent[0*15+n.val]!)=true := by decide +kernel
theorem F122num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F122P n.val) (traceC F122M n.val)) (F122cent[1*15+n.val]!)=true := by decide +kernel
theorem F122all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-3)-number (F122cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F122P F122M F122Pw F122Mw F122Pwi F122Mwi F122Pini F122Mini F122Ptrans F122Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F122num0 n
 · exact F122num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
