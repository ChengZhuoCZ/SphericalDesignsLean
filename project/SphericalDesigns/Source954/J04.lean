import SphericalDesigns.Source954.J04F0
import SphericalDesigns.Source954.J04F1
import SphericalDesigns.Source954.J04F2
import SphericalDesigns.Source954.J04F3
import SphericalDesigns.Source954.J04T0
import SphericalDesigns.Source954.J04T1
import SphericalDesigns.Source954.J04T2
import SphericalDesigns.Source954.J04T3
namespace SphericalDesigns.Construction.BoxFFT.Mass954
theorem butterfly_F04:∀j:Fin 1024,Packed.check 4 zF04 zF05 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_F04p0
 · exact butterfly_F04p1
 · exact butterfly_F04p2
 · exact butterfly_F04p3
 · exact butterfly_F04p4
 · exact butterfly_F04p5
 · exact butterfly_F04p6
 · exact butterfly_F04p7
 · exact butterfly_F04p8
 · exact butterfly_F04p9
 · exact butterfly_F04p10
 · exact butterfly_F04p11
 · exact butterfly_F04p12
 · exact butterfly_F04p13
 · exact butterfly_F04p14
 · exact butterfly_F04p15

theorem butterfly_T04:∀j:Fin 1024,Packed.check 4 zT04 zT05 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_T04p0
 · exact butterfly_T04p1
 · exact butterfly_T04p2
 · exact butterfly_T04p3
 · exact butterfly_T04p4
 · exact butterfly_T04p5
 · exact butterfly_T04p6
 · exact butterfly_T04p7
 · exact butterfly_T04p8
 · exact butterfly_T04p9
 · exact butterfly_T04p10
 · exact butterfly_T04p11
 · exact butterfly_T04p12
 · exact butterfly_T04p13
 · exact butterfly_T04p14
 · exact butterfly_T04p15

end SphericalDesigns.Construction.BoxFFT.Mass954
