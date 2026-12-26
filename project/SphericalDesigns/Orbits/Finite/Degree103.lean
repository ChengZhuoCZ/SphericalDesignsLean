import SphericalDesigns.Orbits.Finite.Degree103.Part000
import SphericalDesigns.Orbits.Finite.Degree103.Part001
import SphericalDesigns.Orbits.Finite.Degree103.Part002
import SphericalDesigns.Orbits.Finite.Degree103.Part003
import SphericalDesigns.Orbits.Finite.Degree103.Part004
import SphericalDesigns.Orbits.Finite.Degree103.Part005
import SphericalDesigns.Orbits.Finite.Degree103.Part006
import SphericalDesigns.Orbits.Finite.Degree103.Part007
import SphericalDesigns.Orbits.Finite.Degree103.Part008
import SphericalDesigns.Orbits.Finite.Degree103.Part009
import SphericalDesigns.Orbits.Finite.Degree103.Part010
import SphericalDesigns.Orbits.Finite.Degree103.Part011
import SphericalDesigns.Orbits.Finite.Degree103.Part012
import SphericalDesigns.Orbits.Finite.Degree103.Part013
import SphericalDesigns.Orbits.Finite.Degree103.Part014
import SphericalDesigns.Orbits.Finite.Degree103.Part015
import SphericalDesigns.Orbits.Finite.Degree103.Part016
import SphericalDesigns.Orbits.Finite.Degree103.Part017
import SphericalDesigns.Orbits.Finite.Degree103.Part018
import SphericalDesigns.Orbits.Finite.Degree103.Part019
import SphericalDesigns.Orbits.Finite.Degree103.Part020
import SphericalDesigns.Orbits.Finite.Degree103.Part021
import SphericalDesigns.Orbits.Finite.Degree103.Part022
import SphericalDesigns.Orbits.Finite.Degree103.Part023
import SphericalDesigns.Orbits.Finite.Degree103.Part024
import SphericalDesigns.Orbits.Finite.Degree103.Part025

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 103 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows5) (Fast.combine rows10 rows15)) (Fast.combine (Fast.combine rows20 rows25) (Fast.combine rows30 (Fast.combine rows35 rows40)))) (Fast.combine (Fast.combine (Fast.combine rows45 rows50) (Fast.combine rows51 (Fast.combine rows56 rows61))) (Fast.combine (Fast.combine rows66 rows71) (Fast.combine rows76 (Fast.combine rows81 rows86))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows91 rows96) (Fast.combine rows99 (Fast.combine rows104 rows109))) (Fast.combine (Fast.combine rows114 rows119) (Fast.combine rows124 (Fast.combine rows129 rows134)))) (Fast.combine (Fast.combine (Fast.combine rows139 rows143) (Fast.combine rows148 (Fast.combine rows153 rows158))) (Fast.combine (Fast.combine rows163 rows168) (Fast.combine rows173 (Fast.combine rows178 rows183)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows188 rows193) (Fast.combine rows198 rows203)) (Fast.combine (Fast.combine rows208 rows213) (Fast.combine rows218 (Fast.combine rows219 rows224)))) (Fast.combine (Fast.combine (Fast.combine rows229 rows234) (Fast.combine rows239 (Fast.combine rows244 rows249))) (Fast.combine (Fast.combine rows251 rows256) (Fast.combine rows261 (Fast.combine rows266 rows271))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows276 rows279) (Fast.combine rows284 (Fast.combine rows289 rows294))) (Fast.combine (Fast.combine rows299 rows303) (Fast.combine rows308 (Fast.combine rows313 rows318)))) (Fast.combine (Fast.combine (Fast.combine rows323 rows328) (Fast.combine rows333 (Fast.combine rows338 rows339))) (Fast.combine (Fast.combine rows344 rows349) (Fast.combine rows351 (Fast.combine rows356 rows359)))))))

end SphericalDesigns.Orbits.Degree103
