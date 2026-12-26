import SphericalDesigns.Terms954.F223P
import SphericalDesigns.Terms954.F223M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F223cent : Array (ℤ×ℤ) := #[(-0x6,0x0),(-0xa,0x0),(0x32,0x0),(0xf3,0x0),(-0x24,0x0),(-0x1c6,0x0),(0x5,0x0),(0x2c9,0x0),(0x34,0x0),(-0x405,0x0),(-0x8f,0x0),(0x584,0x0),(0x117,0x0),(-0x755,0x0),(-0x1db,0x0),(0xa,0x0),(0x0,0x0),(-0x51,0x0),(-0xa,0x0),(0x5b,0x0),(0x14,0x0),(-0x67,0x0),(-0x1f,0x0),(0x74,0x0),(0x2d,0x0),(-0x83,0x0),(-0x3f,0x0),(0x95,0x0),(0x55,0x0),(-0xaa,0x0)]
theorem F223num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F223P n.val) (traceC F223M n.val)) (F223cent[0*15+n.val]!)=true := by decide +kernel
theorem F223num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F223P n.val) (traceC F223M n.val)) (F223cent[1*15+n.val]!)=true := by decide +kernel
theorem F223all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (98)-number (F223cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F223P F223M F223Pw F223Mw F223Pwi F223Mwi F223Pini F223Mini F223Ptrans F223Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F223num0 n
 · exact F223num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
