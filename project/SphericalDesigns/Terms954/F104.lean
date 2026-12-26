import SphericalDesigns.Terms954.F104P
import SphericalDesigns.Terms954.F104M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F104cent : Array (ℤ×ℤ) := #[(0x31ace8e7,0x0),(-0x124736c,0x0),(-0x196c5f0b4,0x0),(0x1c1098ab,0x0),(0x1c5f1c3a3,0x0),(-0x344a1416,0x0),(-0x1f9ef954f,0x0),(0x51ceac69,0x0),(0x232f420fa,0x0),(-0x757cfa75,0x0),(-0x2715ab271,0x0),(0xa053f6a9,0x0),(0x2b57f980d,0x0),(-0xd37653d1,0x0),(-0x2ffbeef7e,0x0),(0x1247118,0x0),(-0x5c6aa,0x0),(-0x95ab7db,0x0),(0x8de5fd,0x0),(0xa718e9a,0x0),(-0x108540e,0x0),(-0xba5bad9,0x0),(0x19d6bdb,0x0),(0xcf8f6a4,0x0),(-0x2517bc7,0x0),(-0xe6dd171,0x0),(0x3296f7f,0x0),(0x1006fe95,0x0),(-0x42ade63,0x0),(-0x11c75529,0x0)]
theorem F104num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F104P n.val) (traceC F104M n.val)) (F104cent[0*15+n.val]!)=true := by decide +kernel
theorem F104num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F104P n.val) (traceC F104M n.val)) (F104cent[1*15+n.val]!)=true := by decide +kernel
theorem F104all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-21)-number (F104cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F104P F104M F104Pw F104Mw F104Pwi F104Mwi F104Pini F104Mini F104Ptrans F104Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F104num0 n
 · exact F104num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
