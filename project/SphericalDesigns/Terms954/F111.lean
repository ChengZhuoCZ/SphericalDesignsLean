import SphericalDesigns.Terms954.F111P
import SphericalDesigns.Terms954.F111M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F111cent : Array (ℤ×ℤ) := #[(0x7be4d753,0x0),(-0x2ad6380,0x0),(-0x3f6840c33,0x0),(0x41c59c79,0x0),(0x46bf4a6c9,0x0),(-0x7a78e6be,0x0),(-0x4ed406291,0x0),(0xbf70175c,0x0),(0x57ad7cb22,0x0),(-0x11294b656,0x0),(-0x61593eede,0x0),(0x176130d56,0x0),(0x6be5275ca,0x0),(-0x1ec5e5898,0x0),(-0x775f46b29,0x0),(0x2ad5929,0x0),(-0xf833e,0x0),(-0x15ebe21b,0x0),(0x17d1486,0x0),(0x186e561b,0x0),(-0x2c4a20c,0x0),(-0x1b2c7c3e,0x0),(0x4515b67,0x0),(0x1e25dc0b,0x0),(-0x62ca454,0x0),(-0x215cf98a,0x0),(0x860eb1a,0x0),(0x24d436a2,0x0),(-0xaf99145,0x0),(-0x288dd411,0x0)]
theorem F111num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F111P n.val) (traceC F111M n.val)) (F111cent[0*15+n.val]!)=true := by decide +kernel
theorem F111num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F111P n.val) (traceC F111M n.val)) (F111cent[1*15+n.val]!)=true := by decide +kernel
theorem F111all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-14)-number (F111cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F111P F111M F111Pw F111Mw F111Pwi F111Mwi F111Pini F111Mini F111Ptrans F111Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F111num0 n
 · exact F111num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
