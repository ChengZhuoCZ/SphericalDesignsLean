import SphericalDesigns.Terms954.F210P
import SphericalDesigns.Terms954.F210M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F210cent : Array (ℤ×ℤ) := #[(0x2f6,0x0),(0x45,0x0),(-0x183f,0x0),(-0x6a2,0x0),(0x1ade,0x0),(0xc68,0x0),(-0x1d9b,0x0),(-0x1385,0x0),(0x2063,0x0),(0x1c44,0x0),(-0x2322,0x0),(-0x26fc,0x0),(0x25bc,0x0),(0x3417,0x0),(-0x280b,0x0),(-0x45,0x0),(-0x1,0x0),(0x236,0x0),(0x22,0x0),(-0x27f,0x0),(-0x3f,0x0),(0x2d5,0x0),(0x65,0x0),(-0x33b,0x0),(-0x96,0x0),(0x3b5,0x0),(0xd4,0x0),(-0x446,0x0),(-0x124,0x0),(0x4f3,0x0)]
theorem F210num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F210P n.val) (traceC F210M n.val)) (F210cent[0*15+n.val]!)=true := by decide +kernel
theorem F210num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F210P n.val) (traceC F210M n.val)) (F210cent[1*15+n.val]!)=true := by decide +kernel
theorem F210all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (85)-number (F210cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F210P F210M F210Pw F210Mw F210Pwi F210Mwi F210Pini F210Mini F210Ptrans F210Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F210num0 n
 · exact F210num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
