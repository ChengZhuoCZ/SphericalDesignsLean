import SphericalDesigns.Terms954.F116P
import SphericalDesigns.Terms954.F116M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F116cent : Array (ℤ×ℤ) := #[(0xf3020541,0x0),(-0x6044f08,0x0),(-0x7c5cdc5b7,0x0),(0x93ce4192,0x0),(0x8a7f7820f,0x0),(-0x112acc641,0x0),(-0x99df92376,0x0),(0x1ac08ae0b,0x0),(0xaa707bfac,0x0),(-0x2633c0cac,0x0),(-0xbc39b31e6,0x0),(0x33bf9d3d7,0x0),(0xcf41c1eba,0x0),(-0x43a4148ed,0x0),(-0xe38e7fbf2,0x0),(0x6041243,0x0),(-0x34ad91,0x0),(-0x3140e8d3,0x0),(0x50df011,0x0),(0x368fe7f6,0x0),(-0x95b4079,0x0),(-0x3c207569,0x0),(0xe7e54eb,0x0),(0x41d0f9cd,0x0),(-0x1484c288,0x0),(-0x4790e741,0x0),(0x1b7b95bd,0x0),(0x4d4e9fee,0x0),(-0x236dc238,0x0),(-0x52f837c4,0x0)]
theorem F116num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F116P n.val) (traceC F116M n.val)) (F116cent[0*15+n.val]!)=true := by decide +kernel
theorem F116num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F116P n.val) (traceC F116M n.val)) (F116cent[1*15+n.val]!)=true := by decide +kernel
theorem F116all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-9)-number (F116cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F116P F116M F116Pw F116Mw F116Pwi F116Mwi F116Pini F116Mini F116Ptrans F116Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F116num0 n
 · exact F116num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
