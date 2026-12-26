import SphericalDesigns.Terms954.F086P
import SphericalDesigns.Terms954.F086M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F086cent : Array (ℤ×ℤ) := #[(0x20285e0,0x0),(-0x1512a1,0x0),(-0x1074c547,0x0),(0x205ae67,0x0),(0x12471b70,0x0),(-0x3c3b771,0x0),(-0x1438d837,0x0),(0x5e1cce9,0x0),(0x16426c61,0x0),(-0x86e84cb,0x0),(-0x185f477c,0x0),(0xb7a5344,0x0),(0x1a891fba,0x0),(-0xf1792b8,0x0),(-0x1cb79563,0x0),(0x15123e,0x0),(-0xb226,0x0),(-0xac8943,0x0),(0x111888,0x0),(0xc0241f,0x0),(-0x1fd8b2,0x0),(-0xd5741b,0x0),(0x31cf60,0x0),(0xec6226,0x0),(-0x47816e,0x0),(-0x104edc6,0x0),(0x618684,0x0),(0x11f0e2d,0x0),(-0x808aac,0x0),(-0x13aaffd,0x0)]
theorem F086num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F086P n.val) (traceC F086M n.val)) (F086cent[0*15+n.val]!)=true := by decide +kernel
theorem F086num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F086P n.val) (traceC F086M n.val)) (F086cent[1*15+n.val]!)=true := by decide +kernel
theorem F086all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-39)-number (F086cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F086P F086M F086Pw F086Mw F086Pwi F086Mwi F086Pini F086Mini F086Ptrans F086Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F086num0 n
 · exact F086num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
