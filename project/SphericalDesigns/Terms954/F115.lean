import SphericalDesigns.Terms954.F115P
import SphericalDesigns.Terms954.F115M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F115cent : Array (ℤ×ℤ) := #[(0xd28bca63,0x0),(-0x4f6fcf0,0x0),(-0x6bc066f92,0x0),(0x79f6c797,0x0),(0x7813d0fd2,0x0),(-0xe2cdce23,0x0),(-0x858ab4586,0x0),(0x161cc3f6e,0x0),(0x9421ebbf6,0x0),(-0x1f9f836dc,0x0),(-0xa3e56d479,0x0),(0x2aeb0b03b,0x0),(0xb4e0a49e0,0x0),(-0x383a85600,0x0),(-0xc71e82211,0x0),(0x4f6d527,0x0),(-0x26eed7,0x0),(-0x28a513df,0x0),(0x3bc5935,0x0),(0x2d1ddf09,0x0),(-0x6ece4c2,0x0),(-0x31df8c6f,0x0),(0xac062e2,0x0),(0x36d70aef,0x0),(-0xf45182d,0x0),(-0x3bfc23e5,0x0),(0x1489b407,0x0),(0x41458fd9,0x0),(-0x1a9c5c45,0x0),(-0x46a94c3f,0x0)]
theorem F115num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F115P n.val) (traceC F115M n.val)) (F115cent[0*15+n.val]!)=true := by decide +kernel
theorem F115num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F115P n.val) (traceC F115M n.val)) (F115cent[1*15+n.val]!)=true := by decide +kernel
theorem F115all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-10)-number (F115cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F115P F115M F115Pw F115Mw F115Pwi F115Mwi F115Pini F115Mini F115Ptrans F115Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F115num0 n
 · exact F115num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
