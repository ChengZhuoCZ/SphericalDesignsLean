import SphericalDesigns.Terms954.F137P
import SphericalDesigns.Terms954.F137M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F137cent : Array (ℤ×ℤ) := #[(-0xa09939b1,0x0),(-0x38fcf3e,0x0),(0x5230fd82b,0x0),(0x577fbb2c,0x0),(-0x5baacd11b,0x0),(-0xa2d9d8f9,0x0),(0x661265f91,0x0),(0xfe5db459,0x0),(-0x716ce85da,0x0),(-0x16c737e7a,0x0),(0x7dc8ee01f,0x0),(0x1efd2af25,0x0),(-0x8b351f014,0x0),(-0x28b83e84c,0x0),(0x99c02298e,0x0),(0x38fbc1f,0x0),(0x17668b,0x0),(-0x1d295e2f,0x0),(-0x23ed611,0x0),(0x2073ee6c,0x0),(0x42bad9f,0x0),(-0x2404043a,0x0),(-0x67e6b8f,0x0),(0x27d426b4,0x0),(0x94312ea,0x0),(-0x2be419ef,0x0),(-0xc86accc,0x0),(0x30331aa5,0x0),(0x1056f302,0x0),(-0x34bfec5e,0x0)]
theorem F137num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F137P n.val) (traceC F137M n.val)) (F137cent[0*15+n.val]!)=true := by decide +kernel
theorem F137num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F137P n.val) (traceC F137M n.val)) (F137cent[1*15+n.val]!)=true := by decide +kernel
theorem F137all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (12)-number (F137cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F137P F137M F137Pw F137Mw F137Pwi F137Mwi F137Pini F137Mini F137Ptrans F137Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F137num0 n
 · exact F137num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
