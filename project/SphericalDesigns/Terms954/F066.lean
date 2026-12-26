import SphericalDesigns.Terms954.F066P
import SphericalDesigns.Terms954.F066M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F066cent : Array (ℤ×ℤ) := #[(-0x25ad0,0x0),(0x1c9d,0x0),(0x13482c,0x0),(-0x2bf07,0x0),(-0x15826a,0x0),(0x5233c,0x0),(0x17f4b7,0x0),(-0x8169a,0x0),(-0x1a9f2f,0x0),(0xbb866,0x0),(0x1d8240,0x0),(-0x102dd5,0x0),(-0x209c0b,0x0),(0x15a384,0x0),(0x23e75c,0x0),(-0x1c9e,0x0),(0x52,0x0),(0xea6b,0x0),(-0x7da,0x0),(-0x108f1,0x0),(0xf0b,0x0),(0x12d01,0x0),(-0x1888,0x0),(-0x1581f,0x0),(0x254b,0x0),(0x18b9e,0x0),(-0x3693,0x0),(-0x1c8fc,0x0),(0x4dfa,0x0),(0x211e8,0x0)]
theorem F066num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F066P n.val) (traceC F066M n.val)) (F066cent[0*15+n.val]!)=true := by decide +kernel
theorem F066num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F066P n.val) (traceC F066M n.val)) (F066cent[1*15+n.val]!)=true := by decide +kernel
theorem F066all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-59)-number (F066cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F066P F066M F066Pw F066Mw F066Pwi F066Mwi F066Pini F066Mini F066Ptrans F066Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F066num0 n
 · exact F066num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
