import SphericalDesigns.Terms954.F114P
import SphericalDesigns.Terms954.F114M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F114cent : Array (ℤ×ℤ) := #[(0xb78131c8,0x0),(-0x42ca42e,0x0),(-0x5de9df65d,0x0),(0x668c46fb,0x0),(0x68b496854,0x0),(-0xbeca715b,0x0),(-0x748794c1a,0x0),(0x129d77f79,0x0),(0x81651367f,0x0),(-0x1aa67151e,0x0),(-0x8f5b1421e,0x0),(0x24381c526,0x0),(0x9e7767ca9,0x0),(-0x2f8845267,0x0),(-0xaec7a80bd,0x0),(0x42c8910,0x0),(-0x1dc201,0x0),(-0x222d0b58,0x0),(0x2dafd38,0x0),(0x25fde3ee,0x0),(-0x54c9598,0x0),(-0x2a1793cf,0x0),(0x83d920a,0x0),(0x2e6f890f,0x0),(-0xbbb4f72,0x0),(-0x33028c35,0x0),(0xfd404c9,0x0),(0x37cc9796,0x0),(-0x149630ae,0x0),(-0x3cc8fb98,0x0)]
theorem F114num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F114P n.val) (traceC F114M n.val)) (F114cent[0*15+n.val]!)=true := by decide +kernel
theorem F114num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F114P n.val) (traceC F114M n.val)) (F114cent[1*15+n.val]!)=true := by decide +kernel
theorem F114all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-11)-number (F114cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F114P F114M F114Pw F114Mw F114Pwi F114Mwi F114Pini F114Mini F114Ptrans F114Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F114num0 n
 · exact F114num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
