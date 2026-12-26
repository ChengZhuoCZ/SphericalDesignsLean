import SphericalDesigns.Terms954.F239P
import SphericalDesigns.Terms954.F239M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F239cent : Array (ℤ×ℤ) := #[(-0x1c,0x0),(0x0,0x0),(0xe2,0x0),(0xc,0x0),(-0xff,0x0),(-0x17,0x0),(0x123,0x0),(0x25,0x0),(-0x14d,0x0),(-0x36,0x0),(0x180,0x0),(0x4d,0x0),(-0x1be,0x0),(-0x6a,0x0),(0x208,0x0),(0x0,0x0),(0x0,0x0),(-0x4,0x0),(0x1,0x0),(0x5,0x0),(-0x3,0x0),(-0x6,0x0),(0x4,0x0),(0x7,0x0),(-0x6,0x0),(-0x8,0x0),(0x8,0x0),(0xa,0x0),(-0xb,0x0),(-0xd,0x0)]
theorem F239num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F239P n.val) (traceC F239M n.val)) (F239cent[0*15+n.val]!)=true := by decide +kernel
theorem F239num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F239P n.val) (traceC F239M n.val)) (F239cent[1*15+n.val]!)=true := by decide +kernel
theorem F239all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (114)-number (F239cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F239P F239M F239Pw F239Mw F239Pwi F239Mwi F239Pini F239Mini F239Ptrans F239Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F239num0 n
 · exact F239num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
