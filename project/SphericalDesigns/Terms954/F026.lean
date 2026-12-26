import SphericalDesigns.Terms954.F026P
import SphericalDesigns.Terms954.F026M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F026cent : Array (ℤ×ℤ) := #[(-0x2d,0x0),(-0x7,0x0),(0x170,0x0),(0xb3,0x0),(-0x1b2,0x0),(-0x14d,0x0),(0x20a,0x0),(0x20a,0x0),(-0x285,0x0),(-0x2ef,0x0),(0x32b,0x0),(0x403,0x0),(-0x408,0x0),(-0x54d,0x0),(0x52c,0x0),(0x7,0x0),(0x0,0x0),(-0x3c,0x0),(0xb,0x0),(0x43,0x0),(-0x15,0x0),(-0x4b,0x0),(0x21,0x0),(0x53,0x0),(-0x30,0x0),(-0x5d,0x0),(0x42,0x0),(0x68,0x0),(-0x59,0x0),(-0x75,0x0)]
theorem F026num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F026P n.val) (traceC F026M n.val)) (F026cent[0*15+n.val]!)=true := by decide +kernel
theorem F026num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F026P n.val) (traceC F026M n.val)) (F026cent[1*15+n.val]!)=true := by decide +kernel
theorem F026all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-99)-number (F026cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F026P F026M F026Pw F026Mw F026Pwi F026Mwi F026Pini F026Mini F026Ptrans F026Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F026num0 n
 · exact F026num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
