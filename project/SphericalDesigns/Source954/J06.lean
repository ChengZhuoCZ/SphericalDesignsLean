import SphericalDesigns.Source954.J06F0
import SphericalDesigns.Source954.J06F1
import SphericalDesigns.Source954.J06F2
import SphericalDesigns.Source954.J06F3
import SphericalDesigns.Source954.J06T0
import SphericalDesigns.Source954.J06T1
import SphericalDesigns.Source954.J06T2
import SphericalDesigns.Source954.J06T3
namespace SphericalDesigns.Construction.BoxFFT.Mass954
theorem butterfly_F06:∀j:Fin 1024,Packed.check 6 zF06 zF07 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_F06p0
 · exact butterfly_F06p1
 · exact butterfly_F06p2
 · exact butterfly_F06p3
 · exact butterfly_F06p4
 · exact butterfly_F06p5
 · exact butterfly_F06p6
 · exact butterfly_F06p7
 · exact butterfly_F06p8
 · exact butterfly_F06p9
 · exact butterfly_F06p10
 · exact butterfly_F06p11
 · exact butterfly_F06p12
 · exact butterfly_F06p13
 · exact butterfly_F06p14
 · exact butterfly_F06p15

theorem butterfly_T06:∀j:Fin 1024,Packed.check 6 zT06 zT07 j.val=true:=by
 apply Packed.decompose1024
 intro g;fin_cases g
 · exact butterfly_T06p0
 · exact butterfly_T06p1
 · exact butterfly_T06p2
 · exact butterfly_T06p3
 · exact butterfly_T06p4
 · exact butterfly_T06p5
 · exact butterfly_T06p6
 · exact butterfly_T06p7
 · exact butterfly_T06p8
 · exact butterfly_T06p9
 · exact butterfly_T06p10
 · exact butterfly_T06p11
 · exact butterfly_T06p12
 · exact butterfly_T06p13
 · exact butterfly_T06p14
 · exact butterfly_T06p15

end SphericalDesigns.Construction.BoxFFT.Mass954
