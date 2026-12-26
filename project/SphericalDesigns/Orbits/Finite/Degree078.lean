import SphericalDesigns.Orbits.Finite.Degree078.Part000
import SphericalDesigns.Orbits.Finite.Degree078.Part001
import SphericalDesigns.Orbits.Finite.Degree078.Part002
import SphericalDesigns.Orbits.Finite.Degree078.Part003
import SphericalDesigns.Orbits.Finite.Degree078.Part004
import SphericalDesigns.Orbits.Finite.Degree078.Part005
import SphericalDesigns.Orbits.Finite.Degree078.Part006
import SphericalDesigns.Orbits.Finite.Degree078.Part007
import SphericalDesigns.Orbits.Finite.Degree078.Part008
import SphericalDesigns.Orbits.Finite.Degree078.Part009
import SphericalDesigns.Orbits.Finite.Degree078.Part010
import SphericalDesigns.Orbits.Finite.Degree078.Part011
import SphericalDesigns.Orbits.Finite.Degree078.Part012
import SphericalDesigns.Orbits.Finite.Degree078.Part013
import SphericalDesigns.Orbits.Finite.Degree078.Part014
import SphericalDesigns.Orbits.Finite.Degree078.Part015
import SphericalDesigns.Orbits.Finite.Degree078.Part016
import SphericalDesigns.Orbits.Finite.Degree078.Part017

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 78 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 (Fast.combine rows7 rows14)) (Fast.combine rows21 (Fast.combine rows28 rows35))) (Fast.combine (Fast.combine rows42 (Fast.combine rows49 rows56)) (Fast.combine (Fast.combine rows63 rows70) (Fast.combine rows77 rows78)))) (Fast.combine (Fast.combine (Fast.combine rows85 (Fast.combine rows92 rows99)) (Fast.combine (Fast.combine rows106 rows113) (Fast.combine rows120 rows127))) (Fast.combine (Fast.combine rows134 (Fast.combine rows141 rows147)) (Fast.combine (Fast.combine rows154 rows161) (Fast.combine rows168 rows175))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows182 (Fast.combine rows189 rows196)) (Fast.combine rows203 (Fast.combine rows206 rows213))) (Fast.combine (Fast.combine rows220 (Fast.combine rows227 rows234)) (Fast.combine (Fast.combine rows241 rows248) (Fast.combine rows255 rows262)))) (Fast.combine (Fast.combine (Fast.combine rows269 (Fast.combine rows276 rows283)) (Fast.combine (Fast.combine rows290 rows294) (Fast.combine rows301 rows308))) (Fast.combine (Fast.combine rows315 (Fast.combine rows322 rows323)) (Fast.combine (Fast.combine rows330 rows337) (Fast.combine rows342 rows349))))))

end SphericalDesigns.Orbits.Degree078
