import SphericalDesigns.Orbits.Finite.Degree073.Part000
import SphericalDesigns.Orbits.Finite.Degree073.Part001
import SphericalDesigns.Orbits.Finite.Degree073.Part002
import SphericalDesigns.Orbits.Finite.Degree073.Part003
import SphericalDesigns.Orbits.Finite.Degree073.Part004
import SphericalDesigns.Orbits.Finite.Degree073.Part005
import SphericalDesigns.Orbits.Finite.Degree073.Part006
import SphericalDesigns.Orbits.Finite.Degree073.Part007
import SphericalDesigns.Orbits.Finite.Degree073.Part008
import SphericalDesigns.Orbits.Finite.Degree073.Part009
import SphericalDesigns.Orbits.Finite.Degree073.Part010
import SphericalDesigns.Orbits.Finite.Degree073.Part011
import SphericalDesigns.Orbits.Finite.Degree073.Part012
import SphericalDesigns.Orbits.Finite.Degree073.Part013
import SphericalDesigns.Orbits.Finite.Degree073.Part014
import SphericalDesigns.Orbits.Finite.Degree073.Part015
import SphericalDesigns.Orbits.Finite.Degree073.Part016
import SphericalDesigns.Orbits.Finite.Degree073.Part017
import SphericalDesigns.Orbits.Finite.Degree073.Part018
import SphericalDesigns.Orbits.Finite.Degree073.Part019

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 73 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 (Fast.combine rows7 rows14)) (Fast.combine (Fast.combine rows21 rows28) (Fast.combine rows35 rows36))) (Fast.combine (Fast.combine (Fast.combine rows43 rows50) (Fast.combine rows57 rows64)) (Fast.combine (Fast.combine rows71 rows78) (Fast.combine rows85 rows92)))) (Fast.combine (Fast.combine (Fast.combine rows99 (Fast.combine rows104 rows111)) (Fast.combine (Fast.combine rows118 rows125) (Fast.combine rows132 rows135))) (Fast.combine (Fast.combine (Fast.combine rows142 rows149) (Fast.combine rows156 rows163)) (Fast.combine (Fast.combine rows164 rows171) (Fast.combine rows178 rows185))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows191 (Fast.combine rows198 rows205)) (Fast.combine (Fast.combine rows212 rows216) (Fast.combine rows223 rows230))) (Fast.combine (Fast.combine (Fast.combine rows237 rows239) (Fast.combine rows246 rows253)) (Fast.combine (Fast.combine rows260 rows267) (Fast.combine rows274 rows279)))) (Fast.combine (Fast.combine (Fast.combine rows286 (Fast.combine rows293 rows296)) (Fast.combine (Fast.combine rows303 rows310) (Fast.combine rows311 rows318))) (Fast.combine (Fast.combine (Fast.combine rows324 rows331) (Fast.combine rows335 rows342)) (Fast.combine (Fast.combine rows344 rows351) (Fast.combine rows356 rows359))))))

end SphericalDesigns.Orbits.Degree073
