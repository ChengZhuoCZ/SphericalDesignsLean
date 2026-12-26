import SphericalDesigns.Terms954.F092P
import SphericalDesigns.Terms954.F092M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F092cent : Array (ℤ×ℤ) := #[(0x74b5c67,0x0),(-0x3c08f0,0x0),(-0x3bba621a,0x0),(0x5c2dbef,0x0),(0x4284ac06,0x0),(-0xabb2121,0x0),(-0x49e7095b,0x0),(0x10c80cac,0x0),(0x51d9ebb5,0x0),(-0x1815e9b3,0x0),(-0x5a5d97ac,0x0),(0x20d73283,0x0),(0x636f936a,0x0),(-0x2b4509ff,0x0),(-0x6d09ee82,0x0),(0x3c0841,0x0),(-0x192ed,0x0),(-0x1eb9390,0x0),(0x26aaa2,0x0),(0x22459b2,0x0),(-0x480d39,0x0),(-0x262c154,0x0),(0x70bfa3,0x0),(0x2a6ef94,0x0),(-0xa1f8e0,0x0),(-0x2f13b24,0x0),(0xdd1dc8,0x0),(0x341f615,0x0),(-0x123c631,0x0),(-0x3996b1a,0x0)]
theorem F092num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F092P n.val) (traceC F092M n.val)) (F092cent[0*15+n.val]!)=true := by decide +kernel
theorem F092num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F092P n.val) (traceC F092M n.val)) (F092cent[1*15+n.val]!)=true := by decide +kernel
theorem F092all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-33)-number (F092cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F092P F092M F092Pw F092Mw F092Pwi F092Mwi F092Pini F092Mini F092Ptrans F092Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F092num0 n
 · exact F092num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
