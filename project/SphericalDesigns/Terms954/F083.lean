import SphericalDesigns.Terms954.F083P
import SphericalDesigns.Terms954.F083M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F083cent : Array (ℤ×ℤ) := #[(0xe9e19e,0x0),(-0xb3940,0x0),(-0x77ad896,0x0),(0x113b88b,0x0),(0x8499372,0x0),(-0x2010aba,0x0),(-0x92237bf,0x0),(0x3210b99,0x0),(0x9ff115d,0x0),(-0x47b11a8,0x0),(-0xadc24f6,0x0),(0x6174f97,0x0),(0xbb44b70,0x0),(-0x7fec941,0x0),(-0xc80f820,0x0),(0xb38fb,0x0),(-0x6ce3,0x0),(-0x5be3d6,0x0),(0xa72fe,0x0),(0x662fd5,0x0),(-0x1375a1,0x0),(-0x7145ca,0x0),(0x1e6c3d,0x0),(0x7d094b,0x0),(-0x2ba583,0x0),(-0x896c60,0x0),(0x3b7ad4,0x0),(0x9659b3,0x0),(-0x4e50e2,0x0),(-0xa3b2e5,0x0)]
theorem F083num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F083P n.val) (traceC F083M n.val)) (F083cent[0*15+n.val]!)=true := by decide +kernel
theorem F083num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F083P n.val) (traceC F083M n.val)) (F083cent[1*15+n.val]!)=true := by decide +kernel
theorem F083all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-42)-number (F083cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F083P F083M F083Pw F083Mw F083Pwi F083Mwi F083Pini F083Mini F083Ptrans F083Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F083num0 n
 · exact F083num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
