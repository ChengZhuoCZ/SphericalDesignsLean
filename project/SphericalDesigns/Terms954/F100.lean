import SphericalDesigns.Terms954.F100P
import SphericalDesigns.Terms954.F100M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F100cent : Array (ℤ×ℤ) := #[(0x1c11406b,0x0),(-0xb4fe80,0x0),(-0xe5d4c8bc,0x0),(0x115e7526,0x0),(0x100634036,0x0),(-0x205ca16b,0x0),(-0x11d9669bf,0x0),(0x32a1c2ac,0x0),(0x13d812f59,0x0),(-0x48b7dc39,0x0),(-0x1604da59c,0x0),(0x633d0618,0x0),(0x186243ada,0x0),(-0x82e5822c,0x0),(-0x1af2a93a4,0x0),(0xb4fd19,0x0),(-0x3c61b,0x0),(-0x5ca1060,0x0),(0x5cb633,0x0),(0x676b9bc,0x0),(-0xacc188,0x0),(-0x7359d14,0x0),(0x10e52fe,0x0),(0x807d3b4,0x0),(-0x18452a5,0x0),(-0x8eef6a0,0x0),(0x212164d,0x0),(0x9ecb330,0x0),(-0x2bb6de4,0x0),(-0xb02c9c5,0x0)]
theorem F100num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F100P n.val) (traceC F100M n.val)) (F100cent[0*15+n.val]!)=true := by decide +kernel
theorem F100num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F100P n.val) (traceC F100M n.val)) (F100cent[1*15+n.val]!)=true := by decide +kernel
theorem F100all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-25)-number (F100cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F100P F100M F100Pw F100Mw F100Pwi F100Mwi F100Pini F100Mini F100Ptrans F100Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F100num0 n
 · exact F100num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
