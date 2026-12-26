import SphericalDesigns.Terms954.F019P
import SphericalDesigns.Terms954.F019M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F019cent : Array (ℤ×ℤ) := #[(-0x34,0x0),(0x3,0x0),(0x1ae,0x0),(-0x56,0x0),(-0x1e1,0x0),(0xa1,0x0),(0x21a,0x0),(-0xfd,0x0),(-0x25b,0x0),(0x170,0x0),(0x2a3,0x0),(-0x1ff,0x0),(-0x2f3,0x0),(0x2af,0x0),(0x34c,0x0),(-0x3,0x0),(0x0,0x0),(0x1d,0x0),(0x0,0x0),(-0x20,0x0),(0x0,0x0),(0x25,0x0),(0x0,0x0),(-0x2b,0x0),(0x0,0x0),(0x32,0x0),(0x0,0x0),(-0x3b,0x0),(0x0,0x0),(0x45,0x0)]
theorem F019num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F019P n.val) (traceC F019M n.val)) (F019cent[0*15+n.val]!)=true := by decide +kernel
theorem F019num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F019P n.val) (traceC F019M n.val)) (F019cent[1*15+n.val]!)=true := by decide +kernel
theorem F019all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-106)-number (F019cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F019P F019M F019Pw F019Mw F019Pwi F019Mwi F019Pini F019Mini F019Ptrans F019Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F019num0 n
 · exact F019num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
