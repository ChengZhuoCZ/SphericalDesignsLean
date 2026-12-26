import SphericalDesigns.Source954.J05F0
import SphericalDesigns.Source954.J05F1
import SphericalDesigns.Source954.J05F2
import SphericalDesigns.Source954.J05F3
import SphericalDesigns.Source954.J05T0
import SphericalDesigns.Source954.J05T1
import SphericalDesigns.Source954.J05T2
import SphericalDesigns.Source954.J05T3
namespace SphericalDesigns.Construction.BoxFFT.Mass954
theorem butterfly_F05:∀j:Fin 1024,Packed.check 5 zF05 zF06 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_F05p0
 · exact butterfly_F05p1
 · exact butterfly_F05p2
 · exact butterfly_F05p3
 · exact butterfly_F05p4
 · exact butterfly_F05p5
 · exact butterfly_F05p6
 · exact butterfly_F05p7
 · exact butterfly_F05p8
 · exact butterfly_F05p9
 · exact butterfly_F05p10
 · exact butterfly_F05p11
 · exact butterfly_F05p12
 · exact butterfly_F05p13
 · exact butterfly_F05p14
 · exact butterfly_F05p15

theorem butterfly_T05:∀j:Fin 1024,Packed.check 5 zT05 zT06 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_T05p0
 · exact butterfly_T05p1
 · exact butterfly_T05p2
 · exact butterfly_T05p3
 · exact butterfly_T05p4
 · exact butterfly_T05p5
 · exact butterfly_T05p6
 · exact butterfly_T05p7
 · exact butterfly_T05p8
 · exact butterfly_T05p9
 · exact butterfly_T05p10
 · exact butterfly_T05p11
 · exact butterfly_T05p12
 · exact butterfly_T05p13
 · exact butterfly_T05p14
 · exact butterfly_T05p15

end SphericalDesigns.Construction.BoxFFT.Mass954
