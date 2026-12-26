import SphericalDesigns.Terms954.F089P
import SphericalDesigns.Terms954.F089M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F089cent : Array (ℤ×ℤ) := #[(0x3fb0168,0x0),(-0x24a83a,0x0),(-0x2097a3ac,0x0),(0x3848a26,0x0),(0x2441f1da,0x0),(-0x68cfdea,0x0),(-0x2836b144,0x0),(0xa3d99ba,0x0),(0x2c6d4bf2,0x0),(-0xeb0b71d,0x0),(-0x30e21d7e,0x0),(0x14043e09,0x0),(0x358f35bd,0x0),(-0x1a59d5e3,0x0),(-0x3a6bd0f6,0x0),(0x24a7b5,0x0),(-0x11279,0x0),(-0x12c259c,0x0),(0x1a56ea,0x0),(0x14e9444,0x0),(-0x311347,0x0),(-0x174414a,0x0),(0x4cc7ab,0x0),(0x19d2931,0x0),(-0x6e452a,0x0),(-0x1c96a76,0x0),(0x967b29,0x0),(0x1f91bd7,0x0),(-0xc67a7f,0x0),(-0x22c49b8,0x0)]
theorem F089num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F089P n.val) (traceC F089M n.val)) (F089cent[0*15+n.val]!)=true := by decide +kernel
theorem F089num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F089P n.val) (traceC F089M n.val)) (F089cent[1*15+n.val]!)=true := by decide +kernel
theorem F089all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-36)-number (F089cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F089P F089M F089Pw F089Mw F089Pwi F089Mwi F089Pini F089Mini F089Ptrans F089Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F089num0 n
 · exact F089num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
