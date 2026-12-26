import SphericalDesigns.Terms954.F012P
import SphericalDesigns.Terms954.F012M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F012cent : Array (ℤ×ℤ) := #[(0x1d,0x0),(0x0,0x0),(-0xf0,0x0),(0x2,0x0),(0x111,0x0),(-0x4,0x0),(-0x138,0x0),(0x7,0x0),(0x167,0x0),(-0xb,0x0),(-0x1a2,0x0),(0x11,0x0),(0x1e9,0x0),(-0x1b,0x0),(-0x241,0x0),(0x0,0x0),(0x0,0x0),(-0x1,0x0),(-0x2,0x0),(0x1,0x0),(0x4,0x0),(-0x1,0x0),(-0x6,0x0),(0x2,0x0),(0x8,0x0),(-0x3,0x0),(-0xc,0x0),(0x4,0x0),(0xf,0x0),(-0x6,0x0)]
theorem F012num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F012P n.val) (traceC F012M n.val)) (F012cent[0*15+n.val]!)=true := by decide +kernel
theorem F012num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F012P n.val) (traceC F012M n.val)) (F012cent[1*15+n.val]!)=true := by decide +kernel
theorem F012all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-113)-number (F012cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F012P F012M F012Pw F012Mw F012Pwi F012Mwi F012Pini F012Mini F012Ptrans F012Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F012num0 n
 · exact F012num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
