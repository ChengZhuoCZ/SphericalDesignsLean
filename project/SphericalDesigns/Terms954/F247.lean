import SphericalDesigns.Terms954.F247P
import SphericalDesigns.Terms954.F247M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F247cent : Array (ℤ×ℤ) := #[(0x8,0x0),(0x0,0x0),(-0x42,0x0),(0x6,0x0),(0x4c,0x0),(-0xc,0x0),(-0x57,0x0),(0x12,0x0),(0x66,0x0),(-0x1a,0x0),(-0x79,0x0),(0x23,0x0),(0x90,0x0),(-0x2e,0x0),(-0xad,0x0),(0x0,0x0),(0x0,0x0),(-0x2,0x0),(-0x1,0x0),(0x2,0x0),(0x1,0x0),(-0x3,0x0),(-0x2,0x0),(0x3,0x0),(0x3,0x0),(-0x3,0x0),(-0x5,0x0),(0x3,0x0),(0x6,0x0),(-0x4,0x0)]
theorem F247num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F247P n.val) (traceC F247M n.val)) (F247cent[0*15+n.val]!)=true := by decide +kernel
theorem F247num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F247P n.val) (traceC F247M n.val)) (F247cent[1*15+n.val]!)=true := by decide +kernel
theorem F247all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (122)-number (F247cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F247P F247M F247Pw F247Mw F247Pwi F247Mwi F247Pini F247Mini F247Ptrans F247Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F247num0 n
 · exact F247num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
