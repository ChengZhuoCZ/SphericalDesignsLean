import SphericalDesigns.Terms954.F186P
import SphericalDesigns.Terms954.F186M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F186cent : Array (ℤ×ℤ) := #[(0x1296d,0x0),(0x160e,0x0),(-0x982f0,0x0),(-0x21ddf,0x0),(0xa8259,0x0),(0x3f330,0x0),(-0xb87c3,0x0),(-0x631d1,0x0),(0xc87d1,0x0),(0x8ed4c,0x0),(-0xd78d8,0x0),(-0xc3c52,0x0),(0xe4dce,0x0),(0x103938,0x0),(-0xef55d,0x0),(-0x160f,0x0),(-0xb2,0x0),(0xb4a4,0x0),(0x111e,0x0),(-0xcaa1,0x0),(-0x2020,0x0),(0xe39c,0x0),(0x32d2,0x0),(-0x10015,0x0),(-0x4a26,0x0),(0x12080,0x0),(0x6742,0x0),(-0x14555,0x0),(-0x8b8f,0x0),(0x16f0e,0x0)]
theorem F186num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F186P n.val) (traceC F186M n.val)) (F186cent[0*15+n.val]!)=true := by decide +kernel
theorem F186num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F186P n.val) (traceC F186M n.val)) (F186cent[1*15+n.val]!)=true := by decide +kernel
theorem F186all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (61)-number (F186cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F186P F186M F186Pw F186Mw F186Pwi F186Mwi F186Pini F186Mini F186Ptrans F186Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F186num0 n
 · exact F186num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
