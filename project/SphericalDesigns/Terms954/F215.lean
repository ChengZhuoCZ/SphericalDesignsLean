import SphericalDesigns.Terms954.F215P
import SphericalDesigns.Terms954.F215M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F215cent : Array (ℤ×ℤ) := #[(-0x1b1,0x0),(0xa,0x0),(0xddc,0x0),(-0xf4,0x0),(-0xfd4,0x0),(0x1c2,0x0),(0x1244,0x0),(-0x2b5,0x0),(-0x1556,0x0),(0x3ce,0x0),(0x1932,0x0),(-0x50b,0x0),(-0x1e07,0x0),(0x666,0x0),(0x240f,0x0),(-0xa,0x0),(-0x2,0x0),(0x51,0x0),(0x2b,0x0),(-0x58,0x0),(-0x4f,0x0),(0x5e,0x0),(0x7d,0x0),(-0x61,0x0),(-0xb4,0x0),(0x61,0x0),(0xf8,0x0),(-0x5d,0x0),(-0x14a,0x0),(0x52,0x0)]
theorem F215num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F215P n.val) (traceC F215M n.val)) (F215cent[0*15+n.val]!)=true := by decide +kernel
theorem F215num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F215P n.val) (traceC F215M n.val)) (F215cent[1*15+n.val]!)=true := by decide +kernel
theorem F215all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (90)-number (F215cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F215P F215M F215Pw F215Mw F215Pwi F215Mwi F215Pini F215Mini F215Ptrans F215Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F215num0 n
 · exact F215num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
