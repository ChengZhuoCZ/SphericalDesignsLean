import SphericalDesigns.Terms954.F220P
import SphericalDesigns.Terms954.F220M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F220cent : Array (ℤ×ℤ) := #[(-0xeb,0x0),(-0xe,0x0),(0x782,0x0),(0x164,0x0),(-0x867,0x0),(-0x29a,0x0),(0x966,0x0),(0x41b,0x0),(-0xa84,0x0),(-0x5f8,0x0),(0xbc2,0x0),(0x847,0x0),(-0xd23,0x0),(-0xb21,0x0),(0xea8,0x0),(0xe,0x0),(0x0,0x0),(-0x77,0x0),(0x0,0x0),(0x87,0x0),(0x0,0x0),(-0x9a,0x0),(0x0,0x0),(0xb2,0x0),(0x1,0x0),(-0xcf,0x0),(-0x3,0x0),(0xf2,0x0),(0x6,0x0),(-0x11e,0x0)]
theorem F220num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F220P n.val) (traceC F220M n.val)) (F220cent[0*15+n.val]!)=true := by decide +kernel
theorem F220num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F220P n.val) (traceC F220M n.val)) (F220cent[1*15+n.val]!)=true := by decide +kernel
theorem F220all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (95)-number (F220cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F220P F220M F220Pw F220Mw F220Pwi F220Mwi F220Pini F220Mini F220Ptrans F220Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F220num0 n
 · exact F220num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
