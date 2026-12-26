import SphericalDesigns.Terms954.F208P
import SphericalDesigns.Terms954.F208M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F208cent : Array (ℤ×ℤ) := #[(0x661,0x0),(0x4a,0x0),(-0x343d,0x0),(-0x715,0x0),(0x3a97,0x0),(0xd48,0x0),(-0x41ce,0x0),(-0x14fc,0x0),(0x4a07,0x0),(0x1e93,0x0),(-0x5362,0x0),(-0x2a80,0x0),(0x5e04,0x0),(0x3954,0x0),(-0x6a0f,0x0),(-0x4a,0x0),(0x1,0x0),(0x25d,0x0),(-0x15,0x0),(-0x2b0,0x0),(0x25,0x0),(0x317,0x0),(-0x38,0x0),(-0x396,0x0),(0x4d,0x0),(0x434,0x0),(-0x61,0x0),(-0x4f7,0x0),(0x73,0x0),(0x5e8,0x0)]
theorem F208num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F208P n.val) (traceC F208M n.val)) (F208cent[0*15+n.val]!)=true := by decide +kernel
theorem F208num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F208P n.val) (traceC F208M n.val)) (F208cent[1*15+n.val]!)=true := by decide +kernel
theorem F208all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (83)-number (F208cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F208P F208M F208Pw F208Mw F208Pwi F208Mwi F208Pini F208Mini F208Ptrans F208Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F208num0 n
 · exact F208num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
