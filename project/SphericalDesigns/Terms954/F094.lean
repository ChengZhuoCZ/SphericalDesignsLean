import SphericalDesigns.Terms954.F094P
import SphericalDesigns.Terms954.F094M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F094cent : Array (ℤ×ℤ) := #[(0xa8d1fb4,0x0),(-0x5122c8,0x0),(-0x5665b6a8,0x0),(0x7c93eb5,0x0),(0x6045f2ce,0x0),(-0xe811ed9,0x0),(-0x6b0da986,0x0),(0x16afb8c8,0x0),(0x76b7f14a,0x0),(-0x2091acbb,0x0),(-0x834a4dca,0x0),(0x2c6c3498,0x0),(0x90c76325,0x0),(-0x3a8de3f9,0x0),(-0x9f2e1d4e,0x0),(0x5121f9,0x0),(-0x1fd5e,0x0),(-0x2985d19,0x0),(0x30e195,0x0),(0x2e5594f,0x0),(-0x5b1701,0x0),(-0x33a285f,0x0),(0x8e8cd3,0x0),(0x3971939,0x0),(-0xccce1d,0x0),(-0x3fcb9d9,0x0),(0x117a08b,0x0),(0x46b9788,0x0),(-0x1710b29,0x0),(-0x4e43c31,0x0)]
theorem F094num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F094P n.val) (traceC F094M n.val)) (F094cent[0*15+n.val]!)=true := by decide +kernel
theorem F094num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F094P n.val) (traceC F094M n.val)) (F094cent[1*15+n.val]!)=true := by decide +kernel
theorem F094all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-31)-number (F094cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F094P F094M F094Pw F094Mw F094Pwi F094Mwi F094Pini F094Mini F094Ptrans F094Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F094num0 n
 · exact F094num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
