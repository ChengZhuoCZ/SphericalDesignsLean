import SphericalDesigns.Terms954.F120P
import SphericalDesigns.Terms954.F120M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F120cent : Array (ℤ×ℤ) := #[(0x1e90f243e,0x0),(-0x121ae0a9,0x0),(-0xfa3c57b67,0x0),(0x1bcabe793,0x0),(0x11468ef87a,0x0),(-0x3339c261a,0x0),(-0x12f4a81512,0x0),(0x4ed5d471b,0x0),(0x14a0522776,0x0),(-0x6e972136e,0x0),(-0x16449b2739,0x0),(0x92726bbf4,0x0),(0x17dde172b3,0x0),(-0xba54b0cfc,0x0),(-0x196a2c82da,0x0),(0x12185ea2,0x0),(-0x12b3a64,0x0),(-0x9410b63f,0x0),(0x1cb324a9,0x0),(0x9ffc5b71,0x0),(-0x343d1ba2,0x0),(-0xa997ff32,0x0),(0x4ed9e437,0x0),(0xaf5cd68f,0x0),(-0x6b8c5de0,0x0),(-0xb0df413f,0x0),(0x895363d6,0x0),(0xae0608c3,0x0),(-0xa72e9b39,0x0),(-0xa70ca5f7,0x0)]
theorem F120num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F120P n.val) (traceC F120M n.val)) (F120cent[0*15+n.val]!)=true := by decide +kernel
theorem F120num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F120P n.val) (traceC F120M n.val)) (F120cent[1*15+n.val]!)=true := by decide +kernel
theorem F120all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-5)-number (F120cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F120P F120M F120Pw F120Mw F120Pwi F120Mwi F120Pini F120Mini F120Ptrans F120Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F120num0 n
 · exact F120num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
