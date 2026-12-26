import SphericalDesigns.Terms954.F105P
import SphericalDesigns.Terms954.F105M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F105cent : Array (ℤ×ℤ) := #[(0x38e02a68,0x0),(-0x148cbf0,0x0),(-0x1d1bbcbfd,0x0),(0x1f8d7dde,0x0),(0x207c47229,0x0),(-0x3ac94237,0x0),(-0x243576a14,0x0),(0x5bf7b571,0x0),(0x284b40905,0x0),(-0x84125995,0x0),(-0x2cc458708,0x0),(0xb436dffb,0x0),(0x31a78fa35,0x0),(-0xedaad91e,0x0),(-0x36fbc233a,0x0),(0x148c934,0x0),(-0x67a76,0x0),(-0xa84530d,0x0),(0x9f26d0,0x0),(0xbbd8ef7,0x0),(-0x1286dfa,0x0),(-0xd178f59,0x0),(0x1cf89b2,0x0),(0xe942a26,0x0),(-0x2993d37,0x0),(-0x10362b98,0x0),(0x38af726,0x0),(0x120085aa,0x0),(-0x4aadf96,0x0),(-0x13f65024,0x0)]
theorem F105num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F105P n.val) (traceC F105M n.val)) (F105cent[0*15+n.val]!)=true := by decide +kernel
theorem F105num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F105P n.val) (traceC F105M n.val)) (F105cent[1*15+n.val]!)=true := by decide +kernel
theorem F105all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-20)-number (F105cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F105P F105M F105Pw F105Mw F105Pwi F105Mwi F105Pini F105Mini F105Ptrans F105Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F105num0 n
 · exact F105num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
