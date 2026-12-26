import SphericalDesigns.Terms954.F145P
import SphericalDesigns.Terms954.F145M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F145cent : Array (ℤ×ℤ) := #[(-0x38e02a68,0x0),(-0x148cbf0,0x0),(0x1d1bbcbfd,0x0),(0x1f8d7dde,0x0),(-0x207c47229,0x0),(-0x3ac94237,0x0),(0x243576a14,0x0),(0x5bf7b571,0x0),(-0x284b40905,0x0),(-0x84125995,0x0),(0x2cc458708,0x0),(0xb436dffb,0x0),(-0x31a78fa35,0x0),(-0xedaad91e,0x0),(0x36fbc233a,0x0),(0x148c934,0x0),(0x67a76,0x0),(-0xa84530d,0x0),(-0x9f26d0,0x0),(0xbbd8ef7,0x0),(0x1286dfa,0x0),(-0xd178f59,0x0),(-0x1cf89b2,0x0),(0xe942a26,0x0),(0x2993d37,0x0),(-0x10362b98,0x0),(-0x38af726,0x0),(0x120085aa,0x0),(0x4aadf96,0x0),(-0x13f65024,0x0)]
theorem F145num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F145P n.val) (traceC F145M n.val)) (F145cent[0*15+n.val]!)=true := by decide +kernel
theorem F145num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F145P n.val) (traceC F145M n.val)) (F145cent[1*15+n.val]!)=true := by decide +kernel
theorem F145all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (20)-number (F145cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F145P F145M F145Pw F145Mw F145Pwi F145Mwi F145Pini F145Mini F145Ptrans F145Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F145num0 n
 · exact F145num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
