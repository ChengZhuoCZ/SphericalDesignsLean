import SphericalDesigns.Orbits.Finite.Degree095.Part000
import SphericalDesigns.Orbits.Finite.Degree095.Part001
import SphericalDesigns.Orbits.Finite.Degree095.Part002
import SphericalDesigns.Orbits.Finite.Degree095.Part003
import SphericalDesigns.Orbits.Finite.Degree095.Part004
import SphericalDesigns.Orbits.Finite.Degree095.Part005
import SphericalDesigns.Orbits.Finite.Degree095.Part006
import SphericalDesigns.Orbits.Finite.Degree095.Part007
import SphericalDesigns.Orbits.Finite.Degree095.Part008
import SphericalDesigns.Orbits.Finite.Degree095.Part009
import SphericalDesigns.Orbits.Finite.Degree095.Part010
import SphericalDesigns.Orbits.Finite.Degree095.Part011
import SphericalDesigns.Orbits.Finite.Degree095.Part012
import SphericalDesigns.Orbits.Finite.Degree095.Part013
import SphericalDesigns.Orbits.Finite.Degree095.Part014
import SphericalDesigns.Orbits.Finite.Degree095.Part015
import SphericalDesigns.Orbits.Finite.Degree095.Part016
import SphericalDesigns.Orbits.Finite.Degree095.Part017
import SphericalDesigns.Orbits.Finite.Degree095.Part018

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 95 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 (Fast.combine rows6 rows12)) (Fast.combine (Fast.combine rows18 rows24) (Fast.combine rows30 rows36))) (Fast.combine (Fast.combine rows42 (Fast.combine rows47 rows53)) (Fast.combine (Fast.combine rows59 rows65) (Fast.combine rows71 rows77)))) (Fast.combine (Fast.combine (Fast.combine rows83 (Fast.combine rows89 rows91)) (Fast.combine (Fast.combine rows97 rows103) (Fast.combine rows109 rows115))) (Fast.combine (Fast.combine rows121 (Fast.combine rows127 rows131)) (Fast.combine (Fast.combine rows137 rows143) (Fast.combine rows149 rows155))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows161 (Fast.combine rows167 rows173)) (Fast.combine (Fast.combine rows179 rows185) (Fast.combine rows191 rows197))) (Fast.combine (Fast.combine rows199 (Fast.combine rows205 rows211)) (Fast.combine (Fast.combine rows217 rows223) (Fast.combine rows227 rows233)))) (Fast.combine (Fast.combine (Fast.combine rows239 (Fast.combine rows245 rows251)) (Fast.combine (Fast.combine rows257 rows263) (Fast.combine rows269 rows271))) (Fast.combine (Fast.combine rows277 (Fast.combine rows283 rows287)) (Fast.combine (Fast.combine rows293 rows299) (Fast.combine rows305 rows307))))))

end SphericalDesigns.Orbits.Degree095
