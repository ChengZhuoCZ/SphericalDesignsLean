import SphericalDesigns.Terms954.F091P
import SphericalDesigns.Terms954.F091M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F091cent : Array (ℤ×ℤ) := #[(0x6016388,0x0),(-0x333c0d,0x0),(-0x312c6639,0x0),(0x4eaa969,0x0),(0x36beec0a,0x0),(-0x9284570,0x0),(-0x3ccad141,0x0),(0xe51a911,0x0),(0x4347dcc2,0x0),(-0x148c577e,0x0),(-0x4a349343,0x0),(0x1c0303a9,0x0),(0x518cdac3,0x0),(-0x24e5ed70,0x0),(-0x594952c8,0x0),(0x333b6c,0x0),(-0x16433,0x0),(-0x1a383a7,0x0),(0x222eb3,0x0),(0x1d3de7e,0x0),(-0x3fb19a,0x0),(-0x208f2e6,0x0),(0x63aa2b,0x0),(0x242d5b6,0x0),(-0x8f2a58,0x0),(-0x281c796,0x0),(0xc36c48,0x0),(0x2c60332,0x0),(-0x101d6bf,0x0),(-0x30fba73,0x0)]
theorem F091num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F091P n.val) (traceC F091M n.val)) (F091cent[0*15+n.val]!)=true := by decide +kernel
theorem F091num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F091P n.val) (traceC F091M n.val)) (F091cent[1*15+n.val]!)=true := by decide +kernel
theorem F091all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-34)-number (F091cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F091P F091M F091Pw F091Mw F091Pwi F091Mwi F091Pini F091Mini F091Ptrans F091Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F091num0 n
 · exact F091num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
