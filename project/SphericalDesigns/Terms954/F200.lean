import SphericalDesigns.Terms954.F200P
import SphericalDesigns.Terms954.F200M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F200cent : Array (ℤ×ℤ) := #[(-0x747,0x0),(-0x15d,0x0),(0x3b8c,0x0),(0x2188,0x0),(-0x3fce,0x0),(-0x3e8b,0x0),(0x428a,0x0),(0x6206,0x0),(-0x428f,0x0),(-0x8d22,0x0),(0x3ed1,0x0),(0xc137,0x0),(-0x35f5,0x0),(-0xffd1,0x0),(0x2640,0x0),(0x15d,0x0),(0xf,0x0),(-0xb2d,0x0),(-0x16f,0x0),(0xc86,0x0),(0x2b1,0x0),(-0xe0a,0x0),(-0x440,0x0),(0xfc1,0x0),(0x62e,0x0),(-0x11b0,0x0),(-0x894,0x0),(0x13dc,0x0),(0xb8d,0x0),(-0x164c,0x0)]
theorem F200num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F200P n.val) (traceC F200M n.val)) (F200cent[0*15+n.val]!)=true := by decide +kernel
theorem F200num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F200P n.val) (traceC F200M n.val)) (F200cent[1*15+n.val]!)=true := by decide +kernel
theorem F200all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (75)-number (F200cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F200P F200M F200Pw F200Mw F200Pwi F200Mwi F200Pini F200Mini F200Ptrans F200Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F200num0 n
 · exact F200num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
