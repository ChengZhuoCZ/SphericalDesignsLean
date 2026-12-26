import SphericalDesigns.Terms954.F093P
import SphericalDesigns.Terms954.F093M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F093cent : Array (ℤ×ℤ) := #[(0x8ccee08,0x0),(-0x45f7db,0x0),(-0x480fa2dd,0x0),(0x6b6e394,0x0),(0x5046e7a5,0x0),(-0xc81dd1f,0x0),(-0x593ab25c,0x0),(0x138fa594,0x0),(0x62e488f9,0x0),(-0x1c1435cf,0x0),(-0x6d46fd8e,0x0),(0x264ad826,0x0),(0x7861cd62,0x0),(-0x3276c2bb,0x0),(-0x8431185c,0x0),(0x45f71c,0x0),(-0x1c5e2,0x0),(-0x23cea74,0x0),(0x2b8e84,0x0),(0x27f3371,0x0),(-0x512a8c,0x0),(-0x2c8257b,0x0),(0x7f0436,0x0),(0x317f900,0x0),(-0xb67ad6,0x0),(-0x36f1e61,0x0),(0xf921b7,0x0),(0x3ce0325,0x0),(-0x148c60d,0x0),(-0x4350f39,0x0)]
theorem F093num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F093P n.val) (traceC F093M n.val)) (F093cent[0*15+n.val]!)=true := by decide +kernel
theorem F093num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F093P n.val) (traceC F093M n.val)) (F093cent[1*15+n.val]!)=true := by decide +kernel
theorem F093all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-32)-number (F093cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F093P F093M F093Pw F093Mw F093Pwi F093Mwi F093Pini F093Mini F093Ptrans F093Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F093num0 n
 · exact F093num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
