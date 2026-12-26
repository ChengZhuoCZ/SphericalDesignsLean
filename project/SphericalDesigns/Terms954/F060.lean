import SphericalDesigns.Terms954.F060P
import SphericalDesigns.Terms954.F060M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F060cent : Array (ℤ×ℤ) := #[(0x1e60,0x0),(0x656,0x0),(-0xf940,0x0),(-0x9ba4,0x0),(0x12f9e,0x0),(0x120cd,0x0),(-0x17e3d,0x0),(-0x1c0fa,0x0),(0x1f07b,0x0),(0x27ed3,0x0),(-0x2904c,0x0),(-0x35cf7,0x0),(0x369d8,0x0),(0x45db6,0x0),(-0x48be8,0x0),(-0x656,0x0),(0x84,0x0),(0x33dc,0x0),(-0xcb0,0x0),(-0x392f,0x0),(0x17ac,0x0),(0x3e8c,0x0),(-0x251c,0x0),(-0x43a7,0x0),(0x3573,0x0),(0x4840,0x0),(-0x4935,0x0),(-0x4c05,0x0),(0x60fb,0x0),(0x4e86,0x0)]
theorem F060num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F060P n.val) (traceC F060M n.val)) (F060cent[0*15+n.val]!)=true := by decide +kernel
theorem F060num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F060P n.val) (traceC F060M n.val)) (F060cent[1*15+n.val]!)=true := by decide +kernel
theorem F060all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-65)-number (F060cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F060P F060M F060Pw F060Mw F060Pwi F060Mwi F060Pini F060Mini F060Ptrans F060Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F060num0 n
 · exact F060num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
