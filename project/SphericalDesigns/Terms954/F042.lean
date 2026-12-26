import SphericalDesigns.Terms954.F042P
import SphericalDesigns.Terms954.F042M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F042cent : Array (ℤ×ℤ) := #[(-0x661,0x0),(0x4a,0x0),(0x343d,0x0),(-0x715,0x0),(-0x3a97,0x0),(0xd48,0x0),(0x41ce,0x0),(-0x14fc,0x0),(-0x4a07,0x0),(0x1e93,0x0),(0x5362,0x0),(-0x2a80,0x0),(-0x5e04,0x0),(0x3954,0x0),(0x6a0f,0x0),(-0x4a,0x0),(-0x1,0x0),(0x25d,0x0),(0x15,0x0),(-0x2b0,0x0),(-0x25,0x0),(0x317,0x0),(0x38,0x0),(-0x396,0x0),(-0x4d,0x0),(0x434,0x0),(0x61,0x0),(-0x4f7,0x0),(-0x73,0x0),(0x5e8,0x0)]
theorem F042num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F042P n.val) (traceC F042M n.val)) (F042cent[0*15+n.val]!)=true := by decide +kernel
theorem F042num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F042P n.val) (traceC F042M n.val)) (F042cent[1*15+n.val]!)=true := by decide +kernel
theorem F042all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-83)-number (F042cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F042P F042M F042Pw F042Mw F042Pwi F042Mwi F042Pini F042Mini F042Ptrans F042Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F042num0 n
 · exact F042num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
