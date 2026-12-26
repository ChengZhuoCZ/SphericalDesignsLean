import SphericalDesigns.Terms954.F090P
import SphericalDesigns.Terms954.F090M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F090cent : Array (ℤ×ℤ) := #[(0x4e89199,0x0),(-0x2b78d0,0x0),(-0x2830e8fb,0x0),(0x42bf51a,0x0),(0x2cbaaabd,0x0),(-0x7c4edf7,0x0),(-0x31a42239,0x0),(0xc25a815,0x0),(0x36e4c3d3,0x0),(-0x116db17f,0x0),(-0x3c79cd05,0x0),(0x17c0e8b0,0x0),(0x425e0374,0x0),(-0x1f47c1b3,0x0),(-0x48891d60,0x0),(0x2b783d,0x0),(-0x13974,0x0),(-0x163f318,0x0),(0x1e1496,0x0),(0x18ce2d3,0x0),(-0x380c4a,0x0),(-0x1b9c13d,0x0),(0x57b20e,0x0),(0x1ea95b8,0x0),(-0x7df5e4,0x0),(-0x21f8e4a,0x0),(0xabeadb,0x0),(0x258d1f1,0x0),(-0xe2cac3,0x0),(-0x2967df2,0x0)]
theorem F090num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F090P n.val) (traceC F090M n.val)) (F090cent[0*15+n.val]!)=true := by decide +kernel
theorem F090num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F090P n.val) (traceC F090M n.val)) (F090cent[1*15+n.val]!)=true := by decide +kernel
theorem F090all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-35)-number (F090cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F090P F090M F090Pw F090Mw F090Pwi F090Mwi F090Pini F090Mini F090Ptrans F090Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F090num0 n
 · exact F090num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
