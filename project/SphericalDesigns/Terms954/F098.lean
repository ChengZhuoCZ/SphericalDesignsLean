import SphericalDesigns.Terms954.F098P
import SphericalDesigns.Terms954.F098M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F098cent : Array (ℤ×ℤ) := #[(0x14a3b959,0x0),(-0x8c7ce5,0x0),(-0xa901bd60,0x0),(0xd7b57cd,0x0),(0xbc7af491,0x0),(-0x191e4d8a,0x0),(-0xd1da0983,0x0),(0x274c00d0,0x0),(0xe926b6e7,0x0),(-0x386f25ff,0x0),(-0x1027a9c1d,0x0),(0x4d01e3c7,0x0),(0x11decf2f2,0x0),(-0x658f6027,0x0),(-0x13b917f3e,0x0),(0x8c7bbf,0x0),(-0x31155,0x0),(-0x47e6000,0x0),(0x4b5d41,0x0),(0x5044157,0x0),(-0x8c70af,0x0),(-0x5982a5f,0x0),(0xdbc744,0x0),(0x63ae53f,0x0),(-0x13bc1d2,0x0),(-0x6eda0d7,0x0),(0x1af1b89,0x0),(0x7b19804,0x0),(-0x238f47f,0x0),(-0x8880fc0,0x0)]
theorem F098num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F098P n.val) (traceC F098M n.val)) (F098cent[0*15+n.val]!)=true := by decide +kernel
theorem F098num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F098P n.val) (traceC F098M n.val)) (F098cent[1*15+n.val]!)=true := by decide +kernel
theorem F098all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-27)-number (F098cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F098P F098M F098Pw F098Mw F098Pwi F098Mwi F098Pini F098Mini F098Ptrans F098Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F098num0 n
 · exact F098num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
