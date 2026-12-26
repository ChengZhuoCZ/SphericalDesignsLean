import SphericalDesigns.Terms954.F084P
import SphericalDesigns.Terms954.F084M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F084cent : Array (ℤ×ℤ) := #[(0x1348466,0x0),(-0xdfb71,0x0),(-0x9ddf70b,0x0),(0x1577d44,0x0),(0xaf15df9,0x0),(-0x27f4101,0x0),(-0xc14169e,0x0),(0x3e66182,0x0),(0xd3fc553,0x0),(-0x59636de,0x0),(-0xe702417,0x0),(0x7993bab,0x0),(0xf9f9409,0x0),(-0x9fb067a,0x0),(-0x10c6d916,0x0),(0xdfb23,0x0),(-0x8146,0x0),(-0x727a2b,0x0),(0xc67ca,0x0),(0x7f5f82,0x0),(-0x171ae3,0x0),(-0x8d4ef8,0x0),(0x2420c8,0x0),(0x9c2cbc,0x0),(-0x33d806,0x0),(-0xabedd7,0x0),(0x46ac31,0x0),(0xbc7f86,0x0),(-0x5d16d0,0x0),(-0xcdc557,0x0)]
theorem F084num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F084P n.val) (traceC F084M n.val)) (F084cent[0*15+n.val]!)=true := by decide +kernel
theorem F084num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F084P n.val) (traceC F084M n.val)) (F084cent[1*15+n.val]!)=true := by decide +kernel
theorem F084all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-41)-number (F084cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F084P F084M F084Pw F084Mw F084Pwi F084Mwi F084Pini F084Mini F084Ptrans F084Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F084num0 n
 · exact F084num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
