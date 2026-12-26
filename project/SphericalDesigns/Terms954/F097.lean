import SphericalDesigns.Terms954.F097P
import SphericalDesigns.Terms954.F097M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F097cent : Array (ℤ×ℤ) := #[(0x11956c47,0x0),(-0x7b2f66,0x0),(-0x8ffbb963,0x0),(0xbd2448a,0x0),(0xa08bb0df,0x0),(-0x16062cdf,0x0),(-0xb2b3a1a6,0x0),(0x22745df8,0x0),(0xc67700d6,0x0),(-0x317a1f6c,0x0),(-0xdbe8f39a,0x0),(0x43822c9a,0x0),(0xf319fd8a,0x0),(-0x590605fe,0x0),(-0x10c16fc59,0x0),(0x7b2e59,0x0),(-0x2c30e,0x0),(-0x3f0b086,0x0),(0x43da36,0x0),(0x465fc80,0x0),(-0x7e719b,0x0),(-0x4e78195,0x0),(0xc5e12e,0x0),(0x575e645,0x0),(-0x11c4dea,0x0),(-0x6122aa6,0x0),(0x1842e62,0x0),(0x6bd5711,0x0),(-0x2005454,0x0),(-0x77879f6,0x0)]
theorem F097num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F097P n.val) (traceC F097M n.val)) (F097cent[0*15+n.val]!)=true := by decide +kernel
theorem F097num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F097P n.val) (traceC F097M n.val)) (F097cent[1*15+n.val]!)=true := by decide +kernel
theorem F097all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-28)-number (F097cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F097P F097M F097Pw F097Mw F097Pwi F097Mwi F097Pini F097Mini F097Ptrans F097Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F097num0 n
 · exact F097num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
