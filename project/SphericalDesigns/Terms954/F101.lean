import SphericalDesigns.Terms954.F101P
import SphericalDesigns.Terms954.F101M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F101cent : Array (ℤ×ℤ) := #[(0x20896f2b,0x0),(-0xcc9d91,0x0),(-0x10a6e2b12,0x0),(0x13a2c2dc,0x0),(0x129405119,0x0),(-0x2495ec30,0x0),(-0x14b2a81b3,0x0),(0x393dacd2,0x0),(0x17046aa99,0x0),(-0x52362d3f,0x0),(-0x198c90ad2,0x0),(0x7032561c,0x0),(0x1c4e4c0d2,0x0),(-0x93fe3147,0x0),(-0x1f4caa053,0x0),(0xcc9c01,0x0),(-0x42f99,0x0),(-0x68b7cf6,0x0),(0x66d5c6,0x0),(0x74eba11,0x0),(-0xbf9c1a,0x0),(-0x8269b8a,0x0),(0x12bcd88,0x0),(0x91464c2,0x0),(-0x1ae9ef9,0x0),(-0xa19e95f,0x0),(0x24bbdca,0x0),(0xb3915b8,0x0),(-0x3075cf6,0x0),(-0xc73edda,0x0)]
theorem F101num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F101P n.val) (traceC F101M n.val)) (F101cent[0*15+n.val]!)=true := by decide +kernel
theorem F101num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F101P n.val) (traceC F101M n.val)) (F101cent[1*15+n.val]!)=true := by decide +kernel
theorem F101all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-24)-number (F101cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F101P F101M F101Pw F101Mw F101Pwi F101Mwi F101Pini F101Mini F101Ptrans F101Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F101num0 n
 · exact F101num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
