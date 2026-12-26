import SphericalDesigns.Terms954.F217P
import SphericalDesigns.Terms954.F217M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F217cent : Array (ℤ×ℤ) := #[(-0x1be,0x0),(-0x6,0x0),(0xe44,0x0),(0x9b,0x0),(-0x1024,0x0),(-0x125,0x0),(0x125f,0x0),(0x1d8,0x0),(-0x1510,0x0),(-0x2c1,0x0),(0x184f,0x0),(0x3f2,0x0),(-0x1c38,0x0),(-0x584,0x0),(0x20ef,0x0),(0x6,0x0),(-0x1,0x0),(-0x34,0x0),(0x18,0x0),(0x3d,0x0),(-0x2d,0x0),(-0x49,0x0),(0x46,0x0),(0x5b,0x0),(-0x65,0x0),(-0x72,0x0),(0x8a,0x0),(0x92,0x0),(-0xb6,0x0),(-0xbb,0x0)]
theorem F217num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F217P n.val) (traceC F217M n.val)) (F217cent[0*15+n.val]!)=true := by decide +kernel
theorem F217num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F217P n.val) (traceC F217M n.val)) (F217cent[1*15+n.val]!)=true := by decide +kernel
theorem F217all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (92)-number (F217cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F217P F217M F217Pw F217Mw F217Pwi F217Mwi F217Pini F217Mini F217Ptrans F217Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F217num0 n
 · exact F217num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
