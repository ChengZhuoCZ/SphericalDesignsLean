import SphericalDesigns.Terms954.F112P
import SphericalDesigns.Terms954.F112M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F112cent : Array (ℤ×ℤ) := #[(0x8cf08697,0x0),(-0x312ff5d,0x0),(-0x482173dec,0x0),(0x4b85b11c,0x0),(0x507761266,0x0),(-0x8c994085,0x0),(-0x59a22048d,0x0),(0xdbb36e2c,0x0),(0x63a83a4fd,0x0),(-0x13af92d34,0x0),(-0x6e980486f,0x0),(0x1acd878a2,0x0),(0x7a800995c,0x0),(-0x2340bb839,0x0),(-0x876ef7089,0x0),(0x312f17b,0x0),(-0x12dab6,0x0),(-0x192bafa7,0x0),(0x1cf2a41,0x0),(0x1c08d7d4,0x0),(-0x35cd33d,0x0),(-0x1f26d5ed,0x0),(0x53dae8c,0x0),(0x22834bd4,0x0),(-0x77c5fc9,0x0),(-0x261fbed5,0x0),(0xa249b01,0x0),(0x29fd6701,0x0),(-0xd42f583,0x0),(-0x2e1d33d8,0x0)]
theorem F112num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F112P n.val) (traceC F112M n.val)) (F112cent[0*15+n.val]!)=true := by decide +kernel
theorem F112num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F112P n.val) (traceC F112M n.val)) (F112cent[1*15+n.val]!)=true := by decide +kernel
theorem F112all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-13)-number (F112cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F112P F112M F112Pw F112Mw F112Pwi F112Mwi F112Pini F112Mini F112Ptrans F112Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F112num0 n
 · exact F112num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
