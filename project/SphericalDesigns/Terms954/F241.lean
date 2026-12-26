import SphericalDesigns.Terms954.F241P
import SphericalDesigns.Terms954.F241M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F241cent : Array (ℤ×ℤ) := #[(-0x13,0x0),(-0x1,0x0),(0x98,0x0),(0x17,0x0),(-0xaa,0x0),(-0x2c,0x0),(0xc0,0x0),(0x45,0x0),(-0xd9,0x0),(-0x64,0x0),(0xf6,0x0),(0x8b,0x0),(-0x118,0x0),(-0xbc,0x0),(0x13e,0x0),(0x1,0x0),(0x0,0x0),(-0x8,0x0),(0x0,0x0),(0x9,0x0),(-0x1,0x0),(-0xa,0x0),(0x1,0x0),(0xc,0x0),(-0x2,0x0),(-0xe,0x0),(0x2,0x0),(0x10,0x0),(-0x3,0x0),(-0x14,0x0)]
theorem F241num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F241P n.val) (traceC F241M n.val)) (F241cent[0*15+n.val]!)=true := by decide +kernel
theorem F241num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F241P n.val) (traceC F241M n.val)) (F241cent[1*15+n.val]!)=true := by decide +kernel
theorem F241all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (116)-number (F241cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F241P F241M F241Pw F241Mw F241Pwi F241Mwi F241Pini F241Mini F241Ptrans F241Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F241num0 n
 · exact F241num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
