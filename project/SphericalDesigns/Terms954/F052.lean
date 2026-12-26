import SphericalDesigns.Terms954.F052P
import SphericalDesigns.Terms954.F052M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F052cent : Array (ℤ×ℤ) := #[(0x1b57,0x0),(-0x1f9,0x0),(-0xdfd6,0x0),(0x3077,0x0),(0xf88d,0x0),(-0x5a9d,0x0),(-0x112d7,0x0),(0x8e86,0x0),(0x12e30,0x0),(-0xce42,0x0),(-0x14a25,0x0),(0x11c44,0x0),(0x16606,0x0),(-0x17b79,0x0),(-0x180d5,0x0),(0x1f9,0x0),(-0xa,0x0),(-0x1029,0x0),(0xf1,0x0),(0x123b,0x0),(-0x1c8,0x0),(-0x14a8,0x0),(0x2d8,0x0),(0x1788,0x0),(-0x436,0x0),(-0x1aef,0x0),(0x5f8,0x0),(0x1ef6,0x0),(-0x83c,0x0),(-0x23ba,0x0)]
theorem F052num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F052P n.val) (traceC F052M n.val)) (F052cent[0*15+n.val]!)=true := by decide +kernel
theorem F052num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F052P n.val) (traceC F052M n.val)) (F052cent[1*15+n.val]!)=true := by decide +kernel
theorem F052all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-73)-number (F052cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F052P F052M F052Pw F052Mw F052Pwi F052Mwi F052Pini F052Mini F052Ptrans F052Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F052num0 n
 · exact F052num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
