import SphericalDesigns.Terms954.F108P
import SphericalDesigns.Terms954.F108M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F108cent : Array (ℤ×ℤ) := #[(0x5453cf74,0x0),(-0x1d4d802,0x0),(-0x2b286a58d,0x0),(0x2cfdf5e7,0x0),(0x302a7560d,0x0),(-0x53cf8bbe,0x0),(-0x35b023da2,0x0),(0x83152619,0x0),(0x3bbf7ab4d,0x0),(-0xbc2c1288,0x0),(-0x42629c39f,0x0),(0x100a35c68,0x0),(0x49a3f0275,0x0),(-0x152404d98,0x0),(-0x518e1071d,0x0),(0x1d4d321,0x0),(-0x9880e,0x0),(-0xeff02fd,0x0),(0xea2736,0x0),(0x10bb71ba,0x0),(-0x1b3df3a,0x0),(-0x12a4c71e,0x0),(0x2a8fbcc,0x0),(0x14bcb73b,0x0),(-0x3d00d04,0x0),(-0x170688ee,0x0),(0x5307e6a,0x0),(0x19859f54,0x0),(-0x6d29e59,0x0),(-0x1c3d798e,0x0)]
theorem F108num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F108P n.val) (traceC F108M n.val)) (F108cent[0*15+n.val]!)=true := by decide +kernel
theorem F108num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F108P n.val) (traceC F108M n.val)) (F108cent[1*15+n.val]!)=true := by decide +kernel
theorem F108all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-17)-number (F108cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F108P F108M F108Pw F108Mw F108Pwi F108Mwi F108Pini F108Mini F108Ptrans F108Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F108num0 n
 · exact F108num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
