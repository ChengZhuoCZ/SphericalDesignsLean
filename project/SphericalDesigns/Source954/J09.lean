import SphericalDesigns.Source954.J09F0
import SphericalDesigns.Source954.J09F1
import SphericalDesigns.Source954.J09F2
import SphericalDesigns.Source954.J09F3
import SphericalDesigns.Source954.J09T0
import SphericalDesigns.Source954.J09T1
import SphericalDesigns.Source954.J09T2
import SphericalDesigns.Source954.J09T3
namespace SphericalDesigns.Construction.BoxFFT.Mass954
theorem butterfly_F09:∀j:Fin 1024,Packed.check 9 zF09 zF10 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_F09p0
 · exact butterfly_F09p1
 · exact butterfly_F09p2
 · exact butterfly_F09p3
 · exact butterfly_F09p4
 · exact butterfly_F09p5
 · exact butterfly_F09p6
 · exact butterfly_F09p7
 · exact butterfly_F09p8
 · exact butterfly_F09p9
 · exact butterfly_F09p10
 · exact butterfly_F09p11
 · exact butterfly_F09p12
 · exact butterfly_F09p13
 · exact butterfly_F09p14
 · exact butterfly_F09p15

theorem butterfly_T09:∀j:Fin 1024,Packed.check 9 zT09 zT10 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_T09p0
 · exact butterfly_T09p1
 · exact butterfly_T09p2
 · exact butterfly_T09p3
 · exact butterfly_T09p4
 · exact butterfly_T09p5
 · exact butterfly_T09p6
 · exact butterfly_T09p7
 · exact butterfly_T09p8
 · exact butterfly_T09p9
 · exact butterfly_T09p10
 · exact butterfly_T09p11
 · exact butterfly_T09p12
 · exact butterfly_T09p13
 · exact butterfly_T09p14
 · exact butterfly_T09p15

end SphericalDesigns.Construction.BoxFFT.Mass954
