import SphericalDesigns.Source954.J01F0
import SphericalDesigns.Source954.J01F1
import SphericalDesigns.Source954.J01F2
import SphericalDesigns.Source954.J01F3
import SphericalDesigns.Source954.J01T0
import SphericalDesigns.Source954.J01T1
import SphericalDesigns.Source954.J01T2
import SphericalDesigns.Source954.J01T3
namespace SphericalDesigns.Construction.BoxFFT.Mass954
theorem butterfly_F01:∀j:Fin 1024,Packed.check 1 zF01 zF02 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_F01p0
 · exact butterfly_F01p1
 · exact butterfly_F01p2
 · exact butterfly_F01p3
 · exact butterfly_F01p4
 · exact butterfly_F01p5
 · exact butterfly_F01p6
 · exact butterfly_F01p7
 · exact butterfly_F01p8
 · exact butterfly_F01p9
 · exact butterfly_F01p10
 · exact butterfly_F01p11
 · exact butterfly_F01p12
 · exact butterfly_F01p13
 · exact butterfly_F01p14
 · exact butterfly_F01p15

theorem butterfly_T01:∀j:Fin 1024,Packed.check 1 zT01 zT02 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_T01p0
 · exact butterfly_T01p1
 · exact butterfly_T01p2
 · exact butterfly_T01p3
 · exact butterfly_T01p4
 · exact butterfly_T01p5
 · exact butterfly_T01p6
 · exact butterfly_T01p7
 · exact butterfly_T01p8
 · exact butterfly_T01p9
 · exact butterfly_T01p10
 · exact butterfly_T01p11
 · exact butterfly_T01p12
 · exact butterfly_T01p13
 · exact butterfly_T01p14
 · exact butterfly_T01p15

end SphericalDesigns.Construction.BoxFFT.Mass954
