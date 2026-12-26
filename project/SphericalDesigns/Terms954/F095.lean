import SphericalDesigns.Terms954.F095P
import SphericalDesigns.Terms954.F095M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F095cent : Array (ℤ×ℤ) := #[(0xc93989b,0x0),(-0x5da5a4,0x0),(-0x66fb491c,0x0),(0x8fc9b1e,0x0),(0x72c7d717,0x0),(-0x10bde3d9,0x0),(-0x7fae29d2,0x0),(0x1a301486,0x0),(0x8dab77e4,0x0),(-0x25998347,0x0),(-0x9cc8f291,0x0),(0x334a90f3,0x0),(0xad0ceee2,0x0),(-0x439e9410,0x0),(-0xbe79fd84,0x0),(0x5da4c1,0x0),(-0x239bc,0x0),(-0x2fed013,0x0),(0x36aca7,0x0),(0x357ca60,0x0),(-0x65e2ff,0x0),(-0x3b9e645,0x0),(0x9f7304,0x0),(0x4258c89,0x0),(-0xe51726,0x0),(-0x49b6cdf,0x0),(0x138cb90,0x0),(0x51c38dc,0x0),(-0x19cd5d5,0x0),(-0x5a8a16a,0x0)]
theorem F095num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F095P n.val) (traceC F095M n.val)) (F095cent[0*15+n.val]!)=true := by decide +kernel
theorem F095num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F095P n.val) (traceC F095M n.val)) (F095cent[1*15+n.val]!)=true := by decide +kernel
theorem F095all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-30)-number (F095cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F095P F095M F095Pw F095Mw F095Pwi F095Mwi F095Pini F095Mini F095Ptrans F095Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F095num0 n
 · exact F095num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
