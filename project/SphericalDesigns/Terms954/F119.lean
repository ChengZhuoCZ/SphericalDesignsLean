import SphericalDesigns.Terms954.F119P
import SphericalDesigns.Terms954.F119M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F119cent : Array (ℤ×ℤ) := #[(0x18eb8e637,0x0),(-0xcc9ef41,0x0),(-0xcc07cb14a,0x0),(0x13a20f547,0x0),(0xe23254d43,0x0),(-0x2451dee70,0x0),(-0xf99445f1b,0x0),(0x38350ef57,0x0),(0x111bb2a4af,0x0),(-0x4f790968d,0x0),(-0x12a7d3d106,0x0),(0x6a4b8fbfa,0x0),(0x143b4926a0,0x0),(-0x88d6a70dc,0x0),(-0x15d427b5f5,0x0),(0xcc8b9f8,0x0),(-0xadb540,0x0),(-0x68a21908,0x0),(0x10a9e48b,0x0),(0x725398f7,0x0),(-0x1e8eca04,0x0),(-0x7b53d285,0x0),(0x2ea7fc99,0x0),(0x82dae69a,0x0),(-0x40b10f91,0x0),(-0x8892cda4,0x0),(0x545a9f22,0x0),(0x8c3b88f0,0x0),(-0x6946b211,0x0),(-0x8db158fa,0x0)]
theorem F119num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F119P n.val) (traceC F119M n.val)) (F119cent[0*15+n.val]!)=true := by decide +kernel
theorem F119num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F119P n.val) (traceC F119M n.val)) (F119cent[1*15+n.val]!)=true := by decide +kernel
theorem F119all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-6)-number (F119cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F119P F119M F119Pw F119Mw F119Pwi F119Mwi F119Pini F119Mini F119Ptrans F119Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F119num0 n
 · exact F119num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
