import SphericalDesigns.Source954.J02F0
import SphericalDesigns.Source954.J02F1
import SphericalDesigns.Source954.J02F2
import SphericalDesigns.Source954.J02F3
import SphericalDesigns.Source954.J02T0
import SphericalDesigns.Source954.J02T1
import SphericalDesigns.Source954.J02T2
import SphericalDesigns.Source954.J02T3
namespace SphericalDesigns.Construction.BoxFFT.Mass954
theorem butterfly_F02:∀j:Fin 1024,Packed.check 2 zF02 zF03 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_F02p0
 · exact butterfly_F02p1
 · exact butterfly_F02p2
 · exact butterfly_F02p3
 · exact butterfly_F02p4
 · exact butterfly_F02p5
 · exact butterfly_F02p6
 · exact butterfly_F02p7
 · exact butterfly_F02p8
 · exact butterfly_F02p9
 · exact butterfly_F02p10
 · exact butterfly_F02p11
 · exact butterfly_F02p12
 · exact butterfly_F02p13
 · exact butterfly_F02p14
 · exact butterfly_F02p15

theorem butterfly_T02:∀j:Fin 1024,Packed.check 2 zT02 zT03 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_T02p0
 · exact butterfly_T02p1
 · exact butterfly_T02p2
 · exact butterfly_T02p3
 · exact butterfly_T02p4
 · exact butterfly_T02p5
 · exact butterfly_T02p6
 · exact butterfly_T02p7
 · exact butterfly_T02p8
 · exact butterfly_T02p9
 · exact butterfly_T02p10
 · exact butterfly_T02p11
 · exact butterfly_T02p12
 · exact butterfly_T02p13
 · exact butterfly_T02p14
 · exact butterfly_T02p15

end SphericalDesigns.Construction.BoxFFT.Mass954
