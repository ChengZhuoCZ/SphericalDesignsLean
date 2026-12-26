import SphericalDesigns.Terms954.F082P
import SphericalDesigns.Terms954.F082M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F082cent : Array (ℤ×ℤ) := #[(0xae4919,0x0),(-0x8e8c6,0x0),(-0x592e1c4,0x0),(0xdadd7d,0x0),(0x62b16ae,0x0),(-0x1972a6b,0x0),(-0x6c925e6,0x0),(0x27b88a2,0x0),(0x768039c,0x0),(-0x38da534,0x0),(-0x8040d76,0x0),(0x4d3d014,0x0),(0x8989f81,0x0),(-0x654ee1d,0x0),(-0x91fe3eb,0x0),(0x8e88a,0x0),(-0x5af5,0x0),(-0x48f0b1,0x0),(0x8ba88,0x0),(0x51104d,0x0),(-0x1040dd,0x0),(-0x59c593,0x0),(0x1967de,0x0),(0x62f462,0x0),(-0x247063,0x0),(-0x6c8cea,0x0),(0x31a3ea,0x0),(0x767887,0x0),(-0x4154fc,0x0),(-0x80983c,0x0)]
theorem F082num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F082P n.val) (traceC F082M n.val)) (F082cent[0*15+n.val]!)=true := by decide +kernel
theorem F082num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F082P n.val) (traceC F082M n.val)) (F082cent[1*15+n.val]!)=true := by decide +kernel
theorem F082all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-43)-number (F082cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F082P F082M F082Pw F082Mw F082Pwi F082Mwi F082Pini F082Mini F082Ptrans F082Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F082num0 n
 · exact F082num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
