import SphericalDesigns.Terms954.F187P
import SphericalDesigns.Terms954.F187M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F187cent : Array (ℤ×ℤ) := #[(0xb2f7,0x0),(0x11cc,0x0),(-0x5b8d3,0x0),(-0x1b53e,0x0),(0x643d1,0x0),(0x32f12,0x0),(-0x6c625,0x0),(-0x4fc2a,0x0),(0x7327c,0x0),(0x72abc,0x0),(-0x77d5c,0x0),(-0x9cb07,0x0),(0x797fb,0x0),(0xcef8b,0x0),(-0x76f62,0x0),(-0x11cc,0x0),(-0xb9,0x0),(0x91bf,0x0),(0x11cc,0x0),(-0xa2f7,0x0),(-0x2153,0x0),(0xb629,0x0),(0x3489,0x0),(-0xcb83,0x0),(-0x4c44,0x0),(0xe32f,0x0),(0x6989,0x0),(-0xfd52,0x0),(-0x8d91,0x0),(0x11a02,0x0)]
theorem F187num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F187P n.val) (traceC F187M n.val)) (F187cent[0*15+n.val]!)=true := by decide +kernel
theorem F187num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F187P n.val) (traceC F187M n.val)) (F187cent[1*15+n.val]!)=true := by decide +kernel
theorem F187all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (62)-number (F187cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F187P F187M F187Pw F187Mw F187Pwi F187Mwi F187Pini F187Mini F187Ptrans F187Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F187num0 n
 · exact F187num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
