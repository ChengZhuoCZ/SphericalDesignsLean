import SphericalDesigns.Terms954.F040P
import SphericalDesigns.Terms954.F040M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F040cent : Array (ℤ×ℤ) := #[(-0x2f6,0x0),(0x45,0x0),(0x183f,0x0),(-0x6a2,0x0),(-0x1ade,0x0),(0xc68,0x0),(0x1d9b,0x0),(-0x1385,0x0),(-0x2063,0x0),(0x1c44,0x0),(0x2322,0x0),(-0x26fc,0x0),(-0x25bc,0x0),(0x3417,0x0),(0x280b,0x0),(-0x45,0x0),(0x1,0x0),(0x236,0x0),(-0x22,0x0),(-0x27f,0x0),(0x3f,0x0),(0x2d5,0x0),(-0x65,0x0),(-0x33b,0x0),(0x96,0x0),(0x3b5,0x0),(-0xd4,0x0),(-0x446,0x0),(0x124,0x0),(0x4f3,0x0)]
theorem F040num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F040P n.val) (traceC F040M n.val)) (F040cent[0*15+n.val]!)=true := by decide +kernel
theorem F040num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F040P n.val) (traceC F040M n.val)) (F040cent[1*15+n.val]!)=true := by decide +kernel
theorem F040all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-85)-number (F040cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F040P F040M F040Pw F040Mw F040Pwi F040Mwi F040Pini F040Mini F040Ptrans F040Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F040num0 n
 · exact F040num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
