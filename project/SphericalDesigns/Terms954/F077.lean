import SphericalDesigns.Terms954.F077P
import SphericalDesigns.Terms954.F077M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F077cent : Array (ℤ×ℤ) := #[(0x19be67,0x0),(-0x23b29,0x0),(-0xd2b197,0x0),(0x36ce8f,0x0),(0xe5bdcd,0x0),(-0x65c6ba,0x0),(-0xf6cd9f,0x0),(0x9e6af6,0x0),(0x103a8e1,0x0),(-0xe1d32a,0x0),(-0x10a8c28,0x0),(0x13125fd,0x0),(0x1095103,0x0),(-0x18d89e3,0x0),(-0xfd5e43,0x0),(0x23b0e,0x0),(-0x1fb4,0x0),(-0x12431b,0x0),(0x30ac6,0x0),(0x142f93,0x0),(-0x5a8cf,0x0),(-0x162a02,0x0),(0x8d572,0x0),(0x181f21,0x0),(-0xca4e8,0x0),(-0x1a00a7,0x0),(0x112dad,0x0),(0x1bbc77,0x0),(-0x168851,0x0),(-0x1d3be5,0x0)]
theorem F077num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F077P n.val) (traceC F077M n.val)) (F077cent[0*15+n.val]!)=true := by decide +kernel
theorem F077num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F077P n.val) (traceC F077M n.val)) (F077cent[1*15+n.val]!)=true := by decide +kernel
theorem F077all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-48)-number (F077cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F077P F077M F077Pw F077Mw F077Pwi F077Mwi F077Pini F077Mini F077Ptrans F077Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F077num0 n
 · exact F077num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
