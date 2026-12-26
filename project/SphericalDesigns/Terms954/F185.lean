import SphericalDesigns.Terms954.F185P
import SphericalDesigns.Terms954.F185M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F185cent : Array (ℤ×ℤ) := #[(0x1b82f,0x0),(0x19e3,0x0),(-0xe1422,0x0),(-0x27bf5,0x0),(0xfa41e,0x0),(0x4a41d,0x0),(-0x114f56,0x0),(-0x74a87,0x0),(0x130eab,0x0),(0xa888b,0x0),(-0x14dc34,0x0),(-0xe7bf6,0x0),(0x16aef8,0x0),(0x1347f6,0x0),(-0x1879e6,0x0),(-0x19e3,0x0),(-0x93,0x0),(0xd407,0x0),(0xe1d,0x0),(-0xeea5,0x0),(-0x1a9d,0x0),(0x10d74,0x0),(0x2a65,0x0),(-0x13163,0x0),(-0x3e76,0x0),(0x15b48,0x0),(0x580c,0x0),(-0x18c0e,0x0),(-0x78b4,0x0),(0x1c4b3,0x0)]
theorem F185num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F185P n.val) (traceC F185M n.val)) (F185cent[0*15+n.val]!)=true := by decide +kernel
theorem F185num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F185P n.val) (traceC F185M n.val)) (F185cent[1*15+n.val]!)=true := by decide +kernel
theorem F185all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (60)-number (F185cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F185P F185M F185Pw F185Mw F185Pwi F185Mwi F185Pini F185Mini F185Ptrans F185Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F185num0 n
 · exact F185num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
