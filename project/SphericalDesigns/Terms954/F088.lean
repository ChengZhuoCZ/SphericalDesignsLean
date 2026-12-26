import SphericalDesigns.Terms954.F088P
import SphericalDesigns.Terms954.F088M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F088cent : Array (ℤ×ℤ) := #[(0x333529c,0x0),(-0x1eb48d,0x0),(-0x1a348f76,0x0),(0x2f25231,0x0),(0x1d238b22,0x0),(-0x57c913c,0x0),(-0x204b8222,0x0),(0x8936690,0x0),(0x23a40d9b,0x0),(-0xc4ca676,0x0),(-0x2728fb1b,0x0),(0x10c10c4c,0x0),(0x2ad3fbdb,0x0),(-0x160c5adc,0x0),(-0x2e9c2c29,0x0),(0x1eb414,0x0),(-0xef0d,0x0),(-0xfb6914,0x0),(0x16f0c3,0x0),(0x1182bb0,0x0),(-0x2abd68,0x0),(-0x1379480,0x0),(0x42dcb9,0x0),(0x159977e,0x0),(-0x6003b1,0x0),(-0x17e466e,0x0),(0x83015f,0x0),(0x1a5aae4,0x0),(-0xacc16b,0x0),(-0x1cfc3c8,0x0)]
theorem F088num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F088P n.val) (traceC F088M n.val)) (F088cent[0*15+n.val]!)=true := by decide +kernel
theorem F088num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F088P n.val) (traceC F088M n.val)) (F088cent[1*15+n.val]!)=true := by decide +kernel
theorem F088all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-37)-number (F088cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F088P F088M F088Pw F088Mw F088Pwi F088Mwi F088Pini F088Mini F088Ptrans F088Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F088num0 n
 · exact F088num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
