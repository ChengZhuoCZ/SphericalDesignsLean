import SphericalDesigns.Terms954.F075P
import SphericalDesigns.Terms954.F075M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F075cent : Array (ℤ×ℤ) := #[(0x6af2c,0x0),(-0x1138a,0x0),(-0x36aa0c,0x0),(0x1a7054,0x0),(0x399c28,0x0),(-0x3103f9,0x0),(-0x3a61ba,0x0),(0x4c1921,0x0),(0x378c4b,0x0),(-0x6c11b6,0x0),(-0x2ff17e,0x0),(0x914b4d,0x0),(0x222aec,0x0),(-0xbc12ec,0x0),(-0xc8d98,0x0),(0x11377,0x0),(-0x12de,0x0),(-0x8ceeb,0x0),(0x1cf77,0x0),(0x9aff5,0x0),(-0x35da9,0x0),(-0xa8d57,0x0),(0x53fa2,0x0),(0xb585d,0x0),(-0x7806e,0x0),(-0xc059c,0x0),(0xa2c22,0x0),(0xc86ea,0x0),(-0xd4f9d,0x0),(-0xccad9,0x0)]
theorem F075num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F075P n.val) (traceC F075M n.val)) (F075cent[0*15+n.val]!)=true := by decide +kernel
theorem F075num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F075P n.val) (traceC F075M n.val)) (F075cent[1*15+n.val]!)=true := by decide +kernel
theorem F075all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-50)-number (F075cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F075P F075M F075Pw F075Mw F075Pwi F075Mwi F075Pini F075Mini F075Ptrans F075Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F075num0 n
 · exact F075num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
