import SphericalDesigns.Terms954.F109P
import SphericalDesigns.Terms954.F109M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F109cent : Array (ℤ×ℤ) := #[(0x5fe5bb7e,0x0),(-0x211d416,0x0),(-0x311448536,0x0),(0x32d82024,0x0),(0x36c5928c1,0x0),(-0x5eb3f695,0x0),(-0x3d0c08164,0x0),(0x9418b0cf,0x0),(0x43ee40920,0x0),(-0xd48ceb07,0x0),(-0x4b7795b1d,0x0),(0x121ce49f3,0x0),(0x53b3af026,0x0),(-0x17dd61725,0x0),(-0x5cae6e8ea,0x0),(0x211cdf2,0x0),(-0xb0e73,0x0),(-0x10f251fd,0x0),(0x10f9d58,0x0),(0x12e725a4,0x0),(-0x1f976a9,0x0),(-0x150d8daa,0x0),(0x3155e63,0x0),(0x1766e1f3,0x0),(-0x46ab1a4,0x0),(-0x19f662d3,0x0),(0x601ba2e,0x0),(0x1cbf608f,0x0),(-0x7e3afd6,0x0),(-0x1fc53af6,0x0)]
theorem F109num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F109P n.val) (traceC F109M n.val)) (F109cent[0*15+n.val]!)=true := by decide +kernel
theorem F109num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F109P n.val) (traceC F109M n.val)) (F109cent[1*15+n.val]!)=true := by decide +kernel
theorem F109all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-16)-number (F109cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F109P F109M F109Pw F109Mw F109Pwi F109Mwi F109Pini F109Mini F109Ptrans F109Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F109num0 n
 · exact F109num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
