import SphericalDesigns.Terms954.F140P
import SphericalDesigns.Terms954.F140M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F140cent : Array (ℤ×ℤ) := #[(-0x6cff19f7,0x0),(-0x25909b9,0x0),(0x37c879189,0x0),(0x39ad76c4,0x0),(-0x3e3f87eac,0x0),(-0x6b6ada55,0x0),(0x455f1486c,0x0),(0xa7f26e70,0x0),(-0x4d2e19636,0x0),(-0xf0f943e2,0x0),(0x55b91cc14,0x0),(0x148712368,0x0),(-0x5f0cf535c,0x0),(-0x1b08d1861,0x0),(0x6936b62e0,0x0),(0x25901d7,0x0),(0xcfed7,0x0),(-0x133952a6,0x0),(-0x13f3f0d,0x0),(0x156f62f6,0x0),(0x251e678,0x0),(-0x17dbfde8,0x0),(-0x39efd67,0x0),(0x1a7fd051,0x0),(0x52ed08f,0x0),(-0x1d5de2f8,0x0),(-0x70aa9b8,0x0),(0x20793aa5,0x0),(0x93cc7aa,0x0),(-0x23d4d7e6,0x0)]
theorem F140num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F140P n.val) (traceC F140M n.val)) (F140cent[0*15+n.val]!)=true := by decide +kernel
theorem F140num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F140P n.val) (traceC F140M n.val)) (F140cent[1*15+n.val]!)=true := by decide +kernel
theorem F140all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (15)-number (F140cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F140P F140M F140Pw F140Mw F140Pwi F140Mwi F140Pini F140Mini F140Ptrans F140Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F140num0 n
 · exact F140num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
