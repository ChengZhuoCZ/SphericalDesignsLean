import SphericalDesigns.Terms954.F133P
import SphericalDesigns.Terms954.F133M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F133cent : Array (ℤ×ℤ) := #[(-0x11ad28386,0x0),(-0x7785a6c,0x0),(0x90bc34bea,0x0),(0xb780a151,0x0),(-0xa108d055b,0x0),(-0x154b0130c,0x0),(0xb2a78bf01,0x0),(0x21221d295,0x0),(-0xc57aee1b7,0x0),(-0x2f374492a,0x0),(0xd981f112b,0x0),(0x3fc96738f,0x0),(-0xeeba5ba51,0x0),(-0x531af7f0b,0x0),(0x105216f5b8,0x0),(0x777f8e1,0x0),(0x4a38cf,0x0),(-0x3d24b578,0x0),(-0x71f0a1e,0x0),(0x438a0442,0x0),(0xd27eae1,0x0),(-0x4a190628,0x0),(-0x1450f5ed,0x0),(0x50966cd4,0x0),(0x1ca2652d,0x0),(-0x56e3c8ba,0x0),(-0x2621facd,0x0),(0x5ce2adfb,0x0),(0x30d08695,0x0),(-0x62765ce8,0x0)]
theorem F133num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F133P n.val) (traceC F133M n.val)) (F133cent[0*15+n.val]!)=true := by decide +kernel
theorem F133num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F133P n.val) (traceC F133M n.val)) (F133cent[1*15+n.val]!)=true := by decide +kernel
theorem F133all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (8)-number (F133cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F133P F133M F133Pw F133Mw F133Pwi F133Mwi F133Pini F133Mini F133Ptrans F133Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F133num0 n
 · exact F133num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
