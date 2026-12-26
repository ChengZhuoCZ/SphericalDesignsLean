import SphericalDesigns.Terms954.F107P
import SphericalDesigns.Terms954.F107M
import SphericalDesigns.LatitudeTraceTerm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open SphereCert.Support BoxFFT
set_option maxHeartbeats 0
set_option maxRecDepth 131072
def F107cent : Array (ℤ×ℤ) := #[(0x4a132df3,0x0),(-0x19ffa28,0x0),(-0x25e9292bb,0x0),(0x27eb37e0,0x0),(0x2a4f87043,0x0),(-0x4a5dad89,0x0),(-0x2f29ae36a,0x0),(0x7452ec08,0x0),(0x347cf8f9f,0x0),(-0xa7035b6a,0x0),(-0x3a5255ed7,0x0),(0xe3d43c72,0x0),(0x40b2ed439,0x0),(-0x12c5bf1bd,0x0),(-0x47a80d913,0x0),(0x19ff634,0x0),(-0x84ef5,0x0),(-0xd4e27ff,0x0),(0xcc1bcd,0x0),(0xed953f3,0x0),(-0x17c085a,0x0),(-0x108d09d5,0x0),(0x251f445,0x0),(0x126b2688,0x0),(-0x353bfa9,0x0),(-0x1476d889,0x0),(0x4881527,0x0),(0x16b3714f,0x0),(-0x5f674f2,0x0),(-0x19246546,0x0)]
theorem F107num0:∀n:Fin 15,bothAround (nonlinTerm false 4 n.val (traceC F107P n.val) (traceC F107M n.val)) (F107cent[0*15+n.val]!)=true := by decide +kernel
theorem F107num1:∀n:Fin 15,bothAround (nonlinTerm true 4 n.val (traceC F107P n.val) (traceC F107M n.val)) (F107cent[1*15+n.val]!)=true := by decide +kernel
theorem F107all (s:Bool)(n:Fin 15) : ‖Operator.physCoeff (termF s n.val 4) (-18)-number (F107cent[(if s then 15 else 0)+n.val]!)‖≤2/10^12 := by
 apply traceTerm_centers _ _ _ _ F107P F107M F107Pw F107Mw F107Pwi F107Mwi F107Pini F107Mini F107Ptrans F107Mtrans (by decide) (by decide +kernel)
 cases s
 · exact F107num0 n
 · exact F107num1 n
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
