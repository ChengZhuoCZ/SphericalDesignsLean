import SphericalDesigns.Terms954.F085P
import SphericalDesigns.Terms954.F085M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F085cent : Array (ℤ×ℤ) := #[(0x191016c,0x0),(-0x113e7d,0x0),(-0xcd344f0,0x0),(0x1a79f9b,0x0),(0xe3c3098,0x0),(-0x31482b4,0x0),(-0xfbb7ae9,0x0),(0x4cfc869,0x0),(0x114a2774,0x0),(-0x6e52ee3,0x0),(-0x12e3bb7b,0x0),(0x961ec1b,0x0),(0x148233ef,0x0),(-0xc54ad92,0x0),(-0x161db584,0x0),(0x113e25,0x0),(-0x984c,0x0),(-0x8d2fa9,0x0),(0xe9d77,0x0),(0x9d2a06,0x0),(-0x1b391b,0x0),(-0xae7c46,0x0),(0x2a92c5,0x0),(0xc10c4c,0x0),(-0x3d1b03,0x0),(-0xd4d38a,0x0),(0x53521e,0x0),(0xe9c352,0x0),(-0x6dc953,0x0),(-0xffc2c2,0x0)]
theorem F085num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F085P n.val) (traceC F085M n.val)) (F085cent[0*15+n.val]!)=true := by decide +kernel
theorem F085num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F085P n.val) (traceC F085M n.val)) (F085cent[1*15+n.val]!)=true := by decide +kernel
theorem F085all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-40)-number (F085cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F085P F085M F085Pw F085Mw F085Pwi F085Mwi F085Pini F085Mini F085Ptrans F085Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F085num0 n
 · exact F085num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
