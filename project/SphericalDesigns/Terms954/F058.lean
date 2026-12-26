import SphericalDesigns.Terms954.F058P
import SphericalDesigns.Terms954.F058M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F058cent : Array (ℤ×ℤ) := #[(0x4a11,0x0),(0x16d,0x0),(-0x25ed7,0x0),(-0x2307,0x0),(0x2b5c9,0x0),(0x3ffe,0x0),(-0x321be,0x0),(-0x610d,0x0),(0x3aa3a,0x0),(0x84fe,0x0),(-0x455dd,0x0),(-0xaa03,0x0),(0x52c8f,0x0),(0xcd61,0x0),(-0x637b1,0x0),(-0x16d,0x0),(0x50,0x0),(0xba7,0x0),(-0x7a7,0x0),(-0xc3f,0x0),(0xe3f,0x0),(0xc58,0x0),(-0x1643,0x0),(-0xb9b,0x0),(0x1fea,0x0),(0x9bf,0x0),(-0x2b72,0x0),(-0x666,0x0),(0x391e,0x0),(0x11c,0x0)]
theorem F058num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F058P n.val) (traceC F058M n.val)) (F058cent[0*15+n.val]!)=true := by decide +kernel
theorem F058num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F058P n.val) (traceC F058M n.val)) (F058cent[1*15+n.val]!)=true := by decide +kernel
theorem F058all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-67)-number (F058cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F058P F058M F058Pw F058Mw F058Pwi F058Mwi F058Pini F058Mini F058Ptrans F058Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F058num0 n
 · exact F058num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
