import SphericalDesigns.Terms954.F103P
import SphericalDesigns.Terms954.F103M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F103cent : Array (ℤ×ℤ) := #[(0x2b45ccef,0x0),(-0x103f854,0x0),(-0x16257c188,0x0),(0x18f2a5a4,0x0),(0x18b6848ee,0x0),(-0x2e7b9469,0x0),(-0x1b8a60b21,0x0),(0x48b988e2,0x0),(0x1ea3be995,0x0),(-0x6872c121,0x0),(-0x22076b565,0x0),(0x8e8a5c01,0x0),(0x25ba375de,0x0),(-0xbc035e4f,0x0),(-0x29c0e36a8,0x0),(0x103f650,0x0),(-0x52c56,0x0),(-0x850c148,0x0),(0x7f16ad,0x0),(0x948c089,0x0),(-0xecc3ea,0x0),(-0xa5aeddb,0x0),(0x1725ee1,0x0),(0xb88df37,0x0),(-0x213ce11,0x0),(-0xcd4e4e3,0x0),(0x2d5881c,0x0),(0xe416fea,0x0),(-0x3bca214,0x0),(-0xfd111c1,0x0)]
theorem F103num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F103P n.val) (traceC F103M n.val)) (F103cent[0*15+n.val]!)=true := by decide +kernel
theorem F103num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F103P n.val) (traceC F103M n.val)) (F103cent[1*15+n.val]!)=true := by decide +kernel
theorem F103all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-22)-number (F103cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F103P F103M F103Pw F103Mw F103Pwi F103Mwi F103Pini F103Mini F103Ptrans F103Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F103num0 n
 · exact F103num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
