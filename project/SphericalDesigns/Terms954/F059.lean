import SphericalDesigns.Terms954.F059P
import SphericalDesigns.Terms954.F059M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F059cent : Array (ℤ×ℤ) := #[(0x3b82,0x0),(0x393,0x0),(-0x1e7b9,0x0),(-0x57cf,0x0),(0x23567,0x0),(0xa250,0x0),(-0x29a7f,0x0),(-0xfad4,0x0),(0x32083,0x0),(0x161bc,0x0),(-0x3cfcc,0x0),(-0x1d707,0x0),(0x4b270,0x0),(0x25a01,0x0),(-0x5d48b,0x0),(-0x393,0x0),(0x6a,0x0),(0x1d3f,0x0),(-0xa24,0x0),(-0x1fe0,0x0),(0x12e6,0x0),(0x2237,0x0),(-0x1d95,0x0),(-0x23ed,0x0),(0x2a84,0x0),(0x24ba,0x0),(-0x3a10,0x0),(-0x2442,0x0),(0x4ca6,0x0),(0x220d,0x0)]
theorem F059num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F059P n.val) (traceC F059M n.val)) (F059cent[0*15+n.val]!)=true := by decide +kernel
theorem F059num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F059P n.val) (traceC F059M n.val)) (F059cent[1*15+n.val]!)=true := by decide +kernel
theorem F059all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-66)-number (F059cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F059P F059M F059Pw F059Mw F059Pwi F059Mwi F059Pini F059Mini F059Ptrans F059Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F059num0 n
 · exact F059num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
