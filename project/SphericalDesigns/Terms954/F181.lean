import SphericalDesigns.Terms954.F181P
import SphericalDesigns.Terms954.F181M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F181cent : Array (ℤ×ℤ) := #[(0x43ce2,0x0),(0x136c,0x0),(-0x22b5f1,0x0),(-0x1dd4f,0x0),(0x272827,0x0),(0x38946,0x0),(-0x2c5c68,0x0),(-0x5aea6,0x0),(0x328392,0x0),(0x8789e,0x0),(-0x39c7b9,0x0),(-0xc1d20,0x0),(0x42577a,0x0),(0x10e0ce,0x0),(-0x4c65a6,0x0),(-0x1370,0x0),(0x1c0,0x0),(0x9f5d,0x0),(-0x2aff,0x0),(-0xbb7f,0x0),(0x4f51,0x0),(0xe18b,0x0),(-0x7a2c,0x0),(-0x115b6,0x0),(0xab7c,0x0),(0x15b90,0x0),(-0xe2e7,0x0),(-0x1b74c,0x0),(0x11faa,0x0),(0x22dd8,0x0)]
theorem F181num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F181P n.val) (traceC F181M n.val)) (F181cent[0*15+n.val]!)=true := by decide +kernel
theorem F181num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F181P n.val) (traceC F181M n.val)) (F181cent[1*15+n.val]!)=true := by decide +kernel
theorem F181all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (56)-number (F181cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F181P F181M F181Pw F181Mw F181Pwi F181Mwi F181Pini F181Mini F181Ptrans F181Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F181num0 n
 · exact F181num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
