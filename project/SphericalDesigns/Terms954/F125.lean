import SphericalDesigns.Terms954.F125P
import SphericalDesigns.Terms954.F125M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F125cent : Array (ℤ×ℤ) := #[(0x0,0x0),(-0xee6a8c00a3,0x0),(0x0,0x0),(0x8750a394e6,0x0),(0x0,0x0),(-0x6570c36875,0x0),(0x0,0x0),(0x55608a5eb6,0x0),(0x0,0x0),(-0x4c9c14d746,0x0),(0x0,0x0),(0x479b372bc1,0x0),(0x0,0x0),(-0x44dad9c922,0x0),(0x0,0x0),(-0xee68d70dfe,0x0),(0x0,0x0),(0x2d0ce6f352,0x0),(0x0,0x0),(-0x143a1bc945,0x0),(0x0,0x0),(0xc20d930ab,0x0),(0x0,0x0),(-0x86f811c76,0x0),(0x0,0x0),(0x66c7f2f78,0x0),(0x0,0x0),(-0x5334785b4,0x0),(0x0,0x0),(0x46636a60c,0x0)]
theorem F125num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F125P n.val) (traceC F125M n.val)) (F125cent[0*15+n.val]!)=true := by decide +kernel
theorem F125num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F125P n.val) (traceC F125M n.val)) (F125cent[1*15+n.val]!)=true := by decide +kernel
theorem F125all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (0)-number (F125cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F125P F125M F125Pw F125Mw F125Pwi F125Mwi F125Pini F125Mini F125Ptrans F125Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F125num0 n
 · exact F125num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
