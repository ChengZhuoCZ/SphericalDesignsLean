import SphericalDesigns.Terms954.F046P
import SphericalDesigns.Terms954.F046M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F046cent : Array (ℤ×ℤ) := #[(-0x998,0x0),(-0x26,0x0),(0x4e99,0x0),(0x3ad,0x0),(-0x59a9,0x0),(-0x6ba,0x0),(0x6747,0x0),(0xa3b,0x0),(-0x785b,0x0),(-0xe12,0x0),(0x8db1,0x0),(0x1217,0x0),(-0xa844,0x0),(-0x1605,0x0),(0xc93f,0x0),(0x26,0x0),(-0x9,0x0),(-0x139,0x0),(0xe3,0x0),(0x14b,0x0),(-0x1a8,0x0),(-0x150,0x0),(0x299,0x0),(0x141,0x0),(-0x3bd,0x0),(-0x116,0x0),(0x51e,0x0),(0xc6,0x0),(-0x6c6,0x0),(-0x44,0x0)]
theorem F046num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F046P n.val) (traceC F046M n.val)) (F046cent[0*15+n.val]!)=true := by decide +kernel
theorem F046num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F046P n.val) (traceC F046M n.val)) (F046cent[1*15+n.val]!)=true := by decide +kernel
theorem F046all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-79)-number (F046cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F046P F046M F046Pw F046Mw F046Pwi F046Mwi F046Pini F046Mini F046Ptrans F046Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F046num0 n
 · exact F046num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
