import SphericalDesigns.Source954.J03F0
import SphericalDesigns.Source954.J03F1
import SphericalDesigns.Source954.J03F2
import SphericalDesigns.Source954.J03F3
import SphericalDesigns.Source954.J03T0
import SphericalDesigns.Source954.J03T1
import SphericalDesigns.Source954.J03T2
import SphericalDesigns.Source954.J03T3
namespace SphericalDesigns.Construction.BoxFFT.Mass954
theorem butterfly_F03:∀j:Fin 1024,Packed.check 3 zF03 zF04 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_F03p0
 · exact butterfly_F03p1
 · exact butterfly_F03p2
 · exact butterfly_F03p3
 · exact butterfly_F03p4
 · exact butterfly_F03p5
 · exact butterfly_F03p6
 · exact butterfly_F03p7
 · exact butterfly_F03p8
 · exact butterfly_F03p9
 · exact butterfly_F03p10
 · exact butterfly_F03p11
 · exact butterfly_F03p12
 · exact butterfly_F03p13
 · exact butterfly_F03p14
 · exact butterfly_F03p15

theorem butterfly_T03:∀j:Fin 1024,Packed.check 3 zT03 zT04 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_T03p0
 · exact butterfly_T03p1
 · exact butterfly_T03p2
 · exact butterfly_T03p3
 · exact butterfly_T03p4
 · exact butterfly_T03p5
 · exact butterfly_T03p6
 · exact butterfly_T03p7
 · exact butterfly_T03p8
 · exact butterfly_T03p9
 · exact butterfly_T03p10
 · exact butterfly_T03p11
 · exact butterfly_T03p12
 · exact butterfly_T03p13
 · exact butterfly_T03p14
 · exact butterfly_T03p15

end SphericalDesigns.Construction.BoxFFT.Mass954
