import SphericalDesigns.Terms954.F166P
import SphericalDesigns.Terms954.F166M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F166cent : Array (ℤ×ℤ) := #[(-0x1348466,0x0),(-0xdfb71,0x0),(0x9ddf70b,0x0),(0x1577d44,0x0),(-0xaf15df9,0x0),(-0x27f4101,0x0),(0xc14169e,0x0),(0x3e66182,0x0),(-0xd3fc553,0x0),(-0x59636de,0x0),(0xe702417,0x0),(0x7993bab,0x0),(-0xf9f9409,0x0),(-0x9fb067a,0x0),(0x10c6d916,0x0),(0xdfb23,0x0),(0x8146,0x0),(-0x727a2b,0x0),(-0xc67ca,0x0),(0x7f5f82,0x0),(0x171ae3,0x0),(-0x8d4ef8,0x0),(-0x2420c8,0x0),(0x9c2cbc,0x0),(0x33d806,0x0),(-0xabedd7,0x0),(-0x46ac31,0x0),(0xbc7f86,0x0),(0x5d16d0,0x0),(-0xcdc557,0x0)]
theorem F166num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F166P n.val) (traceC F166M n.val)) (F166cent[0*15+n.val]!)=true := by decide +kernel
theorem F166num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F166P n.val) (traceC F166M n.val)) (F166cent[1*15+n.val]!)=true := by decide +kernel
theorem F166all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (41)-number (F166cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F166P F166M F166Pw F166Mw F166Pwi F166Mwi F166Pini F166Mini F166Ptrans F166Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F166num0 n
 · exact F166num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
