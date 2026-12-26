import SphericalDesigns.Orbits.Finite.Degree074.Part000
import SphericalDesigns.Orbits.Finite.Degree074.Part001
import SphericalDesigns.Orbits.Finite.Degree074.Part002
import SphericalDesigns.Orbits.Finite.Degree074.Part003
import SphericalDesigns.Orbits.Finite.Degree074.Part004
import SphericalDesigns.Orbits.Finite.Degree074.Part005
import SphericalDesigns.Orbits.Finite.Degree074.Part006
import SphericalDesigns.Orbits.Finite.Degree074.Part007
import SphericalDesigns.Orbits.Finite.Degree074.Part008
import SphericalDesigns.Orbits.Finite.Degree074.Part009
import SphericalDesigns.Orbits.Finite.Degree074.Part010
import SphericalDesigns.Orbits.Finite.Degree074.Part011
import SphericalDesigns.Orbits.Finite.Degree074.Part012
import SphericalDesigns.Orbits.Finite.Degree074.Part013
import SphericalDesigns.Orbits.Finite.Degree074.Part014
import SphericalDesigns.Orbits.Finite.Degree074.Part015
import SphericalDesigns.Orbits.Finite.Degree074.Part016
import SphericalDesigns.Orbits.Finite.Degree074.Part017
import SphericalDesigns.Orbits.Finite.Degree074.Part018
import SphericalDesigns.Orbits.Finite.Degree074.Part019

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 74 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 (Fast.combine rows7 rows14)) (Fast.combine (Fast.combine rows21 rows28) (Fast.combine rows35 rows42))) (Fast.combine (Fast.combine (Fast.combine rows49 rows56) (Fast.combine rows63 rows70)) (Fast.combine (Fast.combine rows74 rows81) (Fast.combine rows88 rows95)))) (Fast.combine (Fast.combine (Fast.combine rows102 (Fast.combine rows109 rows116)) (Fast.combine (Fast.combine rows123 rows130) (Fast.combine rows137 rows141))) (Fast.combine (Fast.combine (Fast.combine rows148 rows155) (Fast.combine rows162 rows169)) (Fast.combine (Fast.combine rows176 rows183) (Fast.combine rows190 rows197))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows200 (Fast.combine rows207 rows214)) (Fast.combine (Fast.combine rows221 rows228) (Fast.combine rows235 rows242))) (Fast.combine (Fast.combine (Fast.combine rows249 rows251) (Fast.combine rows258 rows265)) (Fast.combine (Fast.combine rows272 rows279) (Fast.combine rows286 rows293)))) (Fast.combine (Fast.combine (Fast.combine rows294 (Fast.combine rows301 rows308)) (Fast.combine (Fast.combine rows315 rows322) (Fast.combine rows329 rows336))) (Fast.combine (Fast.combine (Fast.combine rows343 rows350) (Fast.combine rows356 rows363)) (Fast.combine (Fast.combine rows370 rows375) (Fast.combine rows382 rows386))))))

end SphericalDesigns.Orbits.Degree074
