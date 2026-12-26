import SphericalDesigns.Orbits.Finite.Degree091.Part000
import SphericalDesigns.Orbits.Finite.Degree091.Part001
import SphericalDesigns.Orbits.Finite.Degree091.Part002
import SphericalDesigns.Orbits.Finite.Degree091.Part003
import SphericalDesigns.Orbits.Finite.Degree091.Part004
import SphericalDesigns.Orbits.Finite.Degree091.Part005
import SphericalDesigns.Orbits.Finite.Degree091.Part006
import SphericalDesigns.Orbits.Finite.Degree091.Part007
import SphericalDesigns.Orbits.Finite.Degree091.Part008
import SphericalDesigns.Orbits.Finite.Degree091.Part009
import SphericalDesigns.Orbits.Finite.Degree091.Part010
import SphericalDesigns.Orbits.Finite.Degree091.Part011
import SphericalDesigns.Orbits.Finite.Degree091.Part012
import SphericalDesigns.Orbits.Finite.Degree091.Part013
import SphericalDesigns.Orbits.Finite.Degree091.Part014
import SphericalDesigns.Orbits.Finite.Degree091.Part015

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 91 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows7) (Fast.combine rows14 (Fast.combine rows21 rows28))) (Fast.combine (Fast.combine rows35 (Fast.combine rows42 rows45)) (Fast.combine rows52 (Fast.combine rows59 rows66)))) (Fast.combine (Fast.combine (Fast.combine rows73 (Fast.combine rows80 rows87)) (Fast.combine rows94 (Fast.combine rows101 rows108))) (Fast.combine (Fast.combine rows115 (Fast.combine rows122 rows125)) (Fast.combine rows132 (Fast.combine rows139 rows146))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows153 rows159) (Fast.combine rows166 (Fast.combine rows173 rows180))) (Fast.combine (Fast.combine rows187 (Fast.combine rows189 rows196)) (Fast.combine rows203 (Fast.combine rows210 rows215)))) (Fast.combine (Fast.combine (Fast.combine rows222 (Fast.combine rows229 rows236)) (Fast.combine rows237 (Fast.combine rows244 rows251))) (Fast.combine (Fast.combine rows255 (Fast.combine rows262 rows269)) (Fast.combine rows276 (Fast.combine rows279 rows285))))))

end SphericalDesigns.Orbits.Degree091
