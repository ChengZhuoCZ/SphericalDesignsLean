import SphericalDesigns.Terms954.F032P
import SphericalDesigns.Terms954.F032M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F032cent : Array (ℤ×ℤ) := #[(0x189,0x0),(-0xb,0x0),(-0xc95,0x0),(0x10f,0x0),(0xe31,0x0),(-0x1fd,0x0),(-0x1012,0x0),(0x329,0x0),(0x124b,0x0),(-0x4a4,0x0),(-0x14ec,0x0),(0x683,0x0),(0x1809,0x0),(-0x8e2,0x0),(-0x1bb7,0x0),(0xb,0x0),(0x1,0x0),(-0x5a,0x0),(-0xf,0x0),(0x68,0x0),(0x1c,0x0),(-0x79,0x0),(-0x2c,0x0),(0x90,0x0),(0x3e,0x0),(-0xac,0x0),(-0x54,0x0),(0xd1,0x0),(0x6e,0x0),(-0x100,0x0)]
theorem F032num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F032P n.val) (traceC F032M n.val)) (F032cent[0*15+n.val]!)=true := by decide +kernel
theorem F032num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F032P n.val) (traceC F032M n.val)) (F032cent[1*15+n.val]!)=true := by decide +kernel
theorem F032all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-93)-number (F032cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F032P F032M F032Pw F032Mw F032Pwi F032Mwi F032Pini F032Mini F032Ptrans F032Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F032num0 n
 · exact F032num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
