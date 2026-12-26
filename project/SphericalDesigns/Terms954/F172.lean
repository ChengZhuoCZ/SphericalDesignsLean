import SphericalDesigns.Terms954.F172P
import SphericalDesigns.Terms954.F172M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F172cent : Array (ℤ×ℤ) := #[(-0x295e3f,0x0),(-0x30fbf,0x0),(0x1529c31,0x0),(0x4b34f6,0x0),(-0x173418d,0x0),(-0x8bbb98,0x0),(0x19266b9,0x0),(0xd9ad0a,0x0),(-0x1ad5a36,0x0),(-0x136ab10,0x0),(0x1c20016,0x0),(0x1a47615,0x0),(-0x1cdc0e7,0x0),(-0x224dd37,0x0),(0x1cd7542,0x0),(0x30f9f,0x0),(0x281b,0x0),(-0x190f94,0x0),(-0x3d938,0x0),(0x1bbeb4,0x0),(0x72950,0x0),(-0x1e8a6e,0x0),(-0xb2eb0,0x0),(0x215d32,0x0),(0x1003b7,0x0),(-0x242787,0x0),(-0x15c5e5,0x0),(0x26d587,0x0),(0x1c95b3,0x0),(-0x294e06,0x0)]
theorem F172num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F172P n.val) (traceC F172M n.val)) (F172cent[0*15+n.val]!)=true := by decide +kernel
theorem F172num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F172P n.val) (traceC F172M n.val)) (F172cent[1*15+n.val]!)=true := by decide +kernel
theorem F172all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (47)-number (F172cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F172P F172M F172Pw F172Mw F172Pwi F172Mwi F172Pini F172Mini F172Ptrans F172Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F172num0 n
 · exact F172num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
