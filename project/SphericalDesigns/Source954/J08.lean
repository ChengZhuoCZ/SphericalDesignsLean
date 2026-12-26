import SphericalDesigns.Source954.J08F0
import SphericalDesigns.Source954.J08F1
import SphericalDesigns.Source954.J08F2
import SphericalDesigns.Source954.J08F3
import SphericalDesigns.Source954.J08T0
import SphericalDesigns.Source954.J08T1
import SphericalDesigns.Source954.J08T2
import SphericalDesigns.Source954.J08T3
namespace SphericalDesigns.Construction.BoxFFT.Mass954
theorem butterfly_F08:∀j:Fin 1024,Packed.check 8 zF08 zF09 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_F08p0
 · exact butterfly_F08p1
 · exact butterfly_F08p2
 · exact butterfly_F08p3
 · exact butterfly_F08p4
 · exact butterfly_F08p5
 · exact butterfly_F08p6
 · exact butterfly_F08p7
 · exact butterfly_F08p8
 · exact butterfly_F08p9
 · exact butterfly_F08p10
 · exact butterfly_F08p11
 · exact butterfly_F08p12
 · exact butterfly_F08p13
 · exact butterfly_F08p14
 · exact butterfly_F08p15

theorem butterfly_T08:∀j:Fin 1024,Packed.check 8 zT08 zT09 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_T08p0
 · exact butterfly_T08p1
 · exact butterfly_T08p2
 · exact butterfly_T08p3
 · exact butterfly_T08p4
 · exact butterfly_T08p5
 · exact butterfly_T08p6
 · exact butterfly_T08p7
 · exact butterfly_T08p8
 · exact butterfly_T08p9
 · exact butterfly_T08p10
 · exact butterfly_T08p11
 · exact butterfly_T08p12
 · exact butterfly_T08p13
 · exact butterfly_T08p14
 · exact butterfly_T08p15

end SphericalDesigns.Construction.BoxFFT.Mass954
