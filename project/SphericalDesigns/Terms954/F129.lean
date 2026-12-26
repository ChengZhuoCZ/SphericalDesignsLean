import SphericalDesigns.Terms954.F129P
import SphericalDesigns.Terms954.F129M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F129cent : Array (ℤ×ℤ) := #[(-0x26e69e04f,0x0),(-0x1bdfd420,0x0),(0x13e6b51fa0,0x0),(0x2ac81b042,0x0),(-0x15d57d747c,0x0),(-0x4e51ed8bd,0x0),(0x17b639106a,0x0),(0x774c70477,0x0),(-0x196e0eceae,0x0),(-0xa4f25ae17,0x0),(0x1af6ed488c,0x0),(0xd68b8783a,0x0),(-0x1c4fe942ca,0x0),(-0x10b70bd891,0x0),(0x1d7cf09a78,0x0),(0x1bd9b34d,0x0),(0x2478527,0x0),(-0xe3c81021,0x0),(-0x37f31190,0x0),(0xf10301a1,0x0),(0x646ff44b,0x0),(-0xf72573f8,0x0),(-0x9469ecc4,0x0),(0xf324350d,0x0),(0xc45bf77b,0x0),(-0xe56072c7,0x0),(-0xf156e692,0x0),(0xcf57d106,0x0),(0x119307f7f,0x0),(-0xb3468ef4,0x0)]
theorem F129num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F129P n.val) (traceC F129M n.val)) (F129cent[0*15+n.val]!)=true := by decide +kernel
theorem F129num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F129P n.val) (traceC F129M n.val)) (F129cent[1*15+n.val]!)=true := by decide +kernel
theorem F129all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (4)-number (F129cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F129P F129M F129Pw F129Mw F129Pwi F129Mwi F129Pini F129Mini F129Ptrans F129Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F129num0 n
 · exact F129num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
