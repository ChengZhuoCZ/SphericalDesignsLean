import SphericalDesigns.Terms954.F081P
import SphericalDesigns.Terms954.F081M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F081cent : Array (ℤ×ℤ) := #[(0x7f4189,0x0),(-0x6fbfb,0x0),(-0x411d08d,0x0),(0xab9336,0x0),(0x47f475a,0x0),(-0x13f1d0e,0x0),(-0x4efa0ea,0x0),(0x1f1e99a,0x0),(0x55e75d2,0x0),(-0x2c84929,0x0),(-0x5c884af,0x0),(0x3c700ea,0x0),(0x629b16e,0x0),(-0x4f33b24,0x0),(-0x67cdd72,0x0),(0x6fbc6,0x0),(-0x4b4d,0x0),(-0x392dc2,0x0),(0x739d8,0x0),(0x3f8051,0x0),(-0xd7416,0x0),(-0x463e76,0x0),(0x150658,0x0),(0x4d4d10,0x0),(-0x1e2579,0x0),(-0x549b6d,0x0),(0x290d35,0x0),(0x5c129a,0x0),(-0x360066,0x0),(-0x63940b,0x0)]
theorem F081num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F081P n.val) (traceC F081M n.val)) (F081cent[0*15+n.val]!)=true := by decide +kernel
theorem F081num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F081P n.val) (traceC F081M n.val)) (F081cent[1*15+n.val]!)=true := by decide +kernel
theorem F081all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-44)-number (F081cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F081P F081M F081Pw F081Mw F081Pwi F081Mwi F081Pini F081Mini F081Ptrans F081Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F081num0 n
 · exact F081num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
