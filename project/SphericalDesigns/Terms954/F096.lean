import SphericalDesigns.Terms954.F096P
import SphericalDesigns.Terms954.F096M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F096cent : Array (ℤ×ℤ) := #[(0xee8ac9c,0x0),(-0x6b9ebb,0x0),(-0x7a148bcd,0x0),(0xa53e15e,0x0),(0x8818c761,0x0),(-0x133d96d2,0x0),(-0x97714b26,0x0),(0x1e193107,0x0),(0xa81e1144,0x0),(-0x2b37e0af,0x0),(-0xba2ccd93,0x0),(0x3af67e2f,0x0),(0xcda86b87,0x0),(-0x4dbea4f2,0x0),(-0xe298176c,0x0),(0x6b9dc5,0x0),(-0x27b70,0x0),(-0x3713b8e,0x0),(0x3cface,0x0),(0x3d79b60,0x0),(-0x71a317,0x0),(-0x4489342,0x0),(0xb1d6cf,0x0),(0x4c4a92e,0x0),(-0xff839c,0x0),(-0x54cb2d8,0x0),(0x15ce086,0x0),(0x5e18ad4,0x0),(-0x1cc7696,0x0),(-0x6840e30,0x0)]
theorem F096num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F096P n.val) (traceC F096M n.val)) (F096cent[0*15+n.val]!)=true := by decide +kernel
theorem F096num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F096P n.val) (traceC F096M n.val)) (F096cent[1*15+n.val]!)=true := by decide +kernel
theorem F096all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-29)-number (F096cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F096P F096M F096Pw F096Mw F096Pwi F096Mwi F096Pini F096Mini F096Ptrans F096Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F096num0 n
 · exact F096num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
