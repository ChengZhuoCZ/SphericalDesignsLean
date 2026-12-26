import SphericalDesigns.Terms954.F124P
import SphericalDesigns.Terms954.F124M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F124cent : Array (ℤ×ℤ) := #[(0xa15b7bc0a,0x0),(-0x1ba7fab91,0x0),(-0x51fe061f76,0x0),(0x2a281f32a8,0x0),(0x3f7391c5f7,0x0),(-0x3623443e1e,0x0),(-0x2ffddb0a6b,0x0),(0x3952de888b,0x0),(0x25c6a4982d,0x0),(-0x3a215b7f30,0x0),(-0x1efc4fe4de,0x0),(0x3a79ba1b18,0x0),(0x1a52c26528,0x0),(-0x3af9b31637,0x0),(-0x17049e246e,0x0),(0x1b449209d,0x0),(-0x93a3f886,0x0),(-0xda98277c7,0x0),(0xdf7d64165,0x0),(0x1563b3f88,0x0),(-0xa2fe2114a,0x0),(0x2244d70c3,0x0),(0x70ba1bbe1,0x0),(-0x30d4e017f,0x0),(-0x50bc68296,0x0),(0x331153209,0x0),(0x3c673a298,0x0),(-0x318f9749b,0x0),(-0x2f088ab9b,0x0),(0x2f1811f2b,0x0)]
theorem F124num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F124P n.val) (traceC F124M n.val)) (F124cent[0*15+n.val]!)=true := by decide +kernel
theorem F124num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F124P n.val) (traceC F124M n.val)) (F124cent[1*15+n.val]!)=true := by decide +kernel
theorem F124all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-1)-number (F124cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F124P F124M F124Pw F124Mw F124Pwi F124Mwi F124Pini F124Mini F124Ptrans F124Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F124num0 n
 · exact F124num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
