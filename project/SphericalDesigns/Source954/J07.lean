import SphericalDesigns.Source954.J07F0
import SphericalDesigns.Source954.J07F1
import SphericalDesigns.Source954.J07F2
import SphericalDesigns.Source954.J07F3
import SphericalDesigns.Source954.J07T0
import SphericalDesigns.Source954.J07T1
import SphericalDesigns.Source954.J07T2
import SphericalDesigns.Source954.J07T3
namespace SphericalDesigns.Construction.BoxFFT.Mass954
theorem butterfly_F07:∀j:Fin 1024,Packed.check 7 zF07 zF08 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_F07p0
 · exact butterfly_F07p1
 · exact butterfly_F07p2
 · exact butterfly_F07p3
 · exact butterfly_F07p4
 · exact butterfly_F07p5
 · exact butterfly_F07p6
 · exact butterfly_F07p7
 · exact butterfly_F07p8
 · exact butterfly_F07p9
 · exact butterfly_F07p10
 · exact butterfly_F07p11
 · exact butterfly_F07p12
 · exact butterfly_F07p13
 · exact butterfly_F07p14
 · exact butterfly_F07p15

theorem butterfly_T07:∀j:Fin 1024,Packed.check 7 zT07 zT08 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_T07p0
 · exact butterfly_T07p1
 · exact butterfly_T07p2
 · exact butterfly_T07p3
 · exact butterfly_T07p4
 · exact butterfly_T07p5
 · exact butterfly_T07p6
 · exact butterfly_T07p7
 · exact butterfly_T07p8
 · exact butterfly_T07p9
 · exact butterfly_T07p10
 · exact butterfly_T07p11
 · exact butterfly_T07p12
 · exact butterfly_T07p13
 · exact butterfly_T07p14
 · exact butterfly_T07p15

end SphericalDesigns.Construction.BoxFFT.Mass954
