import SphericalDesigns.Terms954.F005P
import SphericalDesigns.Terms954.F005M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F005cent : Array (ℤ×ℤ) := #[(-0x3,0x0),(-0x1,0x0),(0x16,0x0),(0x10,0x0),(-0x1a,0x0),(-0x1e,0x0),(0x20,0x0),(0x2f,0x0),(-0x28,0x0),(-0x43,0x0),(0x33,0x0),(0x5d,0x0),(-0x42,0x0),(-0x7b,0x0),(0x56,0x0),(0x1,0x0),(0x0,0x0),(-0x5,0x0),(0x1,0x0),(0x6,0x0),(-0x1,0x0),(-0x7,0x0),(0x2,0x0),(0x8,0x0),(-0x3,0x0),(-0x9,0x0),(0x5,0x0),(0xa,0x0),(-0x6,0x0),(-0xb,0x0)]
theorem F005num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F005P n.val) (traceC F005M n.val)) (F005cent[0*15+n.val]!)=true := by decide +kernel
theorem F005num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F005P n.val) (traceC F005M n.val)) (F005cent[1*15+n.val]!)=true := by decide +kernel
theorem F005all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-120)-number (F005cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F005P F005M F005Pw F005Mw F005Pwi F005Mwi F005Pini F005Mini F005Ptrans F005Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F005num0 n
 · exact F005num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
