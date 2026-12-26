import SphericalDesigns.Terms954.F179P
import SphericalDesigns.Terms954.F179M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F179cent : Array (ℤ×ℤ) := #[(0x468a6,0x0),(-0x1244,0x0),(-0x241f7b,0x0),(0x1c05e,0x0),(0x2953c2,0x0),(-0x32812,0x0),(-0x2fcce1,0x0),(0x4ae9f,0x0),(0x37fd4f,0x0),(-0x6313c,0x0),(-0x4245d4,0x0),(0x78032,0x0),(0x4f1649,0x0),(-0x8588d,0x0),(-0x5eeeb7,0x0),(0x123c,0x0),(0x4e6,0x0),(-0x94fc,0x0),(-0x7856,0x0),(0x95f3,0x0),(0xdf16,0x0),(-0x8b1a,0x0),(-0x15a53,0x0),(0x6d7d,0x0),(0x1ebc7,0x0),(-0x375c,0x0),(-0x29514,0x0),(-0x1e2e,0x0),(0x3578f,0x0),(0x9b5d,0x0)]
theorem F179num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F179P n.val) (traceC F179M n.val)) (F179cent[0*15+n.val]!)=true := by decide +kernel
theorem F179num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F179P n.val) (traceC F179M n.val)) (F179cent[1*15+n.val]!)=true := by decide +kernel
theorem F179all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (54)-number (F179cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F179P F179M F179Pw F179Mw F179Pwi F179Mwi F179Pini F179Mini F179Ptrans F179Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F179num0 n
 · exact F179num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
