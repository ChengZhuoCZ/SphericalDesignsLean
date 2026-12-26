import SphericalDesigns.Orbits.Finite.Degree080.Part000
import SphericalDesigns.Orbits.Finite.Degree080.Part001
import SphericalDesigns.Orbits.Finite.Degree080.Part002
import SphericalDesigns.Orbits.Finite.Degree080.Part003
import SphericalDesigns.Orbits.Finite.Degree080.Part004
import SphericalDesigns.Orbits.Finite.Degree080.Part005
import SphericalDesigns.Orbits.Finite.Degree080.Part006
import SphericalDesigns.Orbits.Finite.Degree080.Part007
import SphericalDesigns.Orbits.Finite.Degree080.Part008
import SphericalDesigns.Orbits.Finite.Degree080.Part009
import SphericalDesigns.Orbits.Finite.Degree080.Part010
import SphericalDesigns.Orbits.Finite.Degree080.Part011
import SphericalDesigns.Orbits.Finite.Degree080.Part012
import SphericalDesigns.Orbits.Finite.Degree080.Part013
import SphericalDesigns.Orbits.Finite.Degree080.Part014
import SphericalDesigns.Orbits.Finite.Degree080.Part015
import SphericalDesigns.Orbits.Finite.Degree080.Part016
import SphericalDesigns.Orbits.Finite.Degree080.Part017
import SphericalDesigns.Orbits.Finite.Degree080.Part018

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 80 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 (Fast.combine rows7 rows14)) (Fast.combine (Fast.combine rows21 rows28) (Fast.combine rows35 rows42))) (Fast.combine (Fast.combine rows49 (Fast.combine rows56 rows63)) (Fast.combine (Fast.combine rows70 rows77) (Fast.combine rows80 rows87)))) (Fast.combine (Fast.combine (Fast.combine rows94 (Fast.combine rows101 rows108)) (Fast.combine (Fast.combine rows115 rows122) (Fast.combine rows129 rows136))) (Fast.combine (Fast.combine rows143 (Fast.combine rows150 rows151)) (Fast.combine (Fast.combine rows158 rows165) (Fast.combine rows172 rows179))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows186 (Fast.combine rows193 rows200)) (Fast.combine (Fast.combine rows207 rows212) (Fast.combine rows219 rows226))) (Fast.combine (Fast.combine rows233 (Fast.combine rows240 rows247)) (Fast.combine (Fast.combine rows254 rows261) (Fast.combine rows263 rows270)))) (Fast.combine (Fast.combine (Fast.combine rows277 (Fast.combine rows284 rows291)) (Fast.combine (Fast.combine rows298 rows304) (Fast.combine rows311 rows318))) (Fast.combine (Fast.combine (Fast.combine rows325 rows332) (Fast.combine rows335 rows342)) (Fast.combine (Fast.combine rows349 rows356) (Fast.combine rows363 rows367))))))

end SphericalDesigns.Orbits.Degree080
