import SphericalDesigns.Terms954.F191P
import SphericalDesigns.Terms954.F191M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F191cent : Array (ℤ×ℤ) := #[(-0x3b82,0x0),(0x393,0x0),(0x1e7b9,0x0),(-0x57cf,0x0),(-0x23567,0x0),(0xa250,0x0),(0x29a7f,0x0),(-0xfad4,0x0),(-0x32083,0x0),(0x161bc,0x0),(0x3cfcc,0x0),(-0x1d707,0x0),(-0x4b270,0x0),(0x25a01,0x0),(0x5d48b,0x0),(-0x393,0x0),(-0x6a,0x0),(0x1d3f,0x0),(0xa24,0x0),(-0x1fe0,0x0),(-0x12e6,0x0),(0x2237,0x0),(0x1d95,0x0),(-0x23ed,0x0),(-0x2a84,0x0),(0x24ba,0x0),(0x3a10,0x0),(-0x2442,0x0),(-0x4ca6,0x0),(0x220d,0x0)]
theorem F191num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F191P n.val) (traceC F191M n.val)) (F191cent[0*15+n.val]!)=true := by decide +kernel
theorem F191num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F191P n.val) (traceC F191M n.val)) (F191cent[1*15+n.val]!)=true := by decide +kernel
theorem F191all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (66)-number (F191cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F191P F191M F191Pw F191Mw F191Pwi F191Mwi F191Pini F191Mini F191Ptrans F191Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F191num0 n
 · exact F191num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
