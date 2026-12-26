import SphericalDesigns.Terms954.F106P
import SphericalDesigns.Terms954.F106M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F106cent : Array (ℤ×ℤ) := #[(0x40f87112,0x0),(-0x171ae1d,0x0),(-0x21404fce4,0x0),(0x2379dc81,0x0),(0x251c2c1ce,0x0),(-0x4217d043,0x0),(-0x295d87085,0x0),(0x67646a90,0x0),(0x2e09078c6,0x0),(-0x9476fa5f,0x0),(-0x33267581a,0x0),(0xca8f2455,0x0),(0x38bdc4b8a,0x0),(-0x10b18e3c4,0x0),(-0x3ed701c77,0x0),(0x171aadb,0x0),(-0x74f27,0x0),(-0xbd314c2,0x0),(0xb38fd3,0x0),(0xd32d80d,0x0),(-0x14e6474,0x0),(-0xeb71aaa,0x0),(0x20ac6a4,0x0),(0x1061c0d6,0x0),(-0x2edfe53,0x0),(-0x1235cd8c,0x0),(0x3fe0deb,0x0),(0x1436698c,0x0),(-0x541bf5e,0x0),(-0x1666e36b,0x0)]
theorem F106num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F106P n.val) (traceC F106M n.val)) (F106cent[0*15+n.val]!)=true := by decide +kernel
theorem F106num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F106P n.val) (traceC F106M n.val)) (F106cent[1*15+n.val]!)=true := by decide +kernel
theorem F106all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-19)-number (F106cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F106P F106M F106Pw F106Mw F106Pwi F106Mwi F106Pini F106Mini F106Ptrans F106Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F106num0 n
 · exact F106num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
