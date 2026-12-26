import SphericalDesigns.Orbits.Finite.Degree109.Part000
import SphericalDesigns.Orbits.Finite.Degree109.Part001
import SphericalDesigns.Orbits.Finite.Degree109.Part002
import SphericalDesigns.Orbits.Finite.Degree109.Part003
import SphericalDesigns.Orbits.Finite.Degree109.Part004
import SphericalDesigns.Orbits.Finite.Degree109.Part005
import SphericalDesigns.Orbits.Finite.Degree109.Part006
import SphericalDesigns.Orbits.Finite.Degree109.Part007
import SphericalDesigns.Orbits.Finite.Degree109.Part008
import SphericalDesigns.Orbits.Finite.Degree109.Part009
import SphericalDesigns.Orbits.Finite.Degree109.Part010
import SphericalDesigns.Orbits.Finite.Degree109.Part011
import SphericalDesigns.Orbits.Finite.Degree109.Part012
import SphericalDesigns.Orbits.Finite.Degree109.Part013
import SphericalDesigns.Orbits.Finite.Degree109.Part014
import SphericalDesigns.Orbits.Finite.Degree109.Part015
import SphericalDesigns.Orbits.Finite.Degree109.Part016
import SphericalDesigns.Orbits.Finite.Degree109.Part017
import SphericalDesigns.Orbits.Finite.Degree109.Part018
import SphericalDesigns.Orbits.Finite.Degree109.Part019
import SphericalDesigns.Orbits.Finite.Degree109.Part020
import SphericalDesigns.Orbits.Finite.Degree109.Part021

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 109 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows5) (Fast.combine rows10 rows15)) (Fast.combine (Fast.combine rows20 rows25) (Fast.combine rows30 rows35))) (Fast.combine (Fast.combine (Fast.combine rows40 rows45) (Fast.combine rows50 rows54)) (Fast.combine (Fast.combine rows59 rows64) (Fast.combine rows69 rows74)))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows79 rows84) (Fast.combine rows89 rows94)) (Fast.combine (Fast.combine rows99 rows104) (Fast.combine rows109 rows114))) (Fast.combine (Fast.combine (Fast.combine rows119 rows124) (Fast.combine rows129 rows134)) (Fast.combine (Fast.combine rows139 rows144) (Fast.combine rows149 (Fast.combine rows154 rows159)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows164 rows169) (Fast.combine rows174 rows179)) (Fast.combine (Fast.combine rows184 rows189) (Fast.combine rows194 rows199))) (Fast.combine (Fast.combine (Fast.combine rows204 rows209) (Fast.combine rows214 rows219)) (Fast.combine (Fast.combine rows224 rows229) (Fast.combine rows234 rows239)))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows244 rows249) (Fast.combine rows254 rows259)) (Fast.combine (Fast.combine rows264 rows269) (Fast.combine rows274 rows279))) (Fast.combine (Fast.combine (Fast.combine rows284 rows289) (Fast.combine rows294 rows299)) (Fast.combine (Fast.combine rows304 rows309) (Fast.combine rows314 (Fast.combine rows319 rows324)))))))

end SphericalDesigns.Orbits.Degree109
