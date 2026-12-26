import SphericalDesigns.Terms954.F099P
import SphericalDesigns.Terms954.F099M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F099cent : Array (ℤ×ℤ) := #[(0x181e615a,0x0),(-0x9fb194,0x0),(-0xc57f0de3,0x0),(0xf532ba2,0x0),(0xdc4957f9,0x0),(-0x1c8d8913,0x0),(-0xf552af44,0x0),(0x2cabe93a,0x0),(0x110a7f064,0x0),(-0x4027df40,0x0),(-0x12e6a579b,0x0),(0x578ca50b,0x0),(0x14eb90edb,0x0),(-0x7378e98f,0x0),(-0x171b012ec,0x0),(0x9fb050,0x0),(-0x36741,0x0),(-0x51ba4be,0x0),(0x539c03,0x0),(0x5b3eba1,0x0),(-0x9bcd07,0x0),(-0x65c396b,0x0),(0xf3cea7,0x0),(0x7157eb8,0x0),(-0x15e4286,0x0),(-0x7e11d76,0x0),(0x1de2e03,0x0),(0x8c087a1,0x0),(-0x27705b7,0x0),(-0x9b53dac,0x0)]
theorem F099num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F099P n.val) (traceC F099M n.val)) (F099cent[0*15+n.val]!)=true := by decide +kernel
theorem F099num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F099P n.val) (traceC F099M n.val)) (F099cent[1*15+n.val]!)=true := by decide +kernel
theorem F099all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-26)-number (F099cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F099P F099M F099Pw F099Mw F099Pwi F099Mwi F099Pini F099Mini F099Ptrans F099Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F099num0 n
 · exact F099num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
