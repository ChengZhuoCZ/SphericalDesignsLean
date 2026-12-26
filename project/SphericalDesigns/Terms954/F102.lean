import SphericalDesigns.Terms954.F102P
import SphericalDesigns.Terms954.F102M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F102cent : Array (ℤ×ℤ) := #[(0x25957f6f,0x0),(-0xe6d46c,0x0),(-0x133c2827f,0x0),(0x1626c389,0x0),(0x157659258,0x0),(-0x2945d62c,0x0),(-0x17ea30c58,0x0),(0x40930815,0x0),(0x1a99cdcdf,0x0),(-0x5cbe852d,0x0),(-0x1d892d295,0x0),(0x7e9226af,0x0),(0x20bc43ade,0x0),(-0xa6f4248d,0x0),(-0x2436eb2ee,0x0),(0xe6d2a9,0x0),(-0x4a5ff,0x0),(-0x762249d,0x0),(0x72327c,0x0),(0x83e651d,0x0),(-0xd4c43b,0x0),(-0x931ef5e,0x0),(0x14cdf47,0x0),(0xa3e30ea,0x0),(-0x1de0ce3,0x0),(-0xb653ae0,0x0),(0x28c5a35,0x0),(0xca93b47,0x0),(-0x35c661e,0x0),(-0xe0c7c6c,0x0)]
theorem F102num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F102P n.val) (traceC F102M n.val)) (F102cent[0*15+n.val]!)=true := by decide +kernel
theorem F102num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F102P n.val) (traceC F102M n.val)) (F102cent[1*15+n.val]!)=true := by decide +kernel
theorem F102all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-23)-number (F102cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F102P F102M F102Pw F102Mw F102Pwi F102Mwi F102Pini F102Mini F102Ptrans F102Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F102num0 n
 · exact F102num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
