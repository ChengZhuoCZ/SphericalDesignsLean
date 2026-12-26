import SphericalDesigns.Orbits.Finite.Degree099.Part000
import SphericalDesigns.Orbits.Finite.Degree099.Part001
import SphericalDesigns.Orbits.Finite.Degree099.Part002
import SphericalDesigns.Orbits.Finite.Degree099.Part003
import SphericalDesigns.Orbits.Finite.Degree099.Part004
import SphericalDesigns.Orbits.Finite.Degree099.Part005
import SphericalDesigns.Orbits.Finite.Degree099.Part006
import SphericalDesigns.Orbits.Finite.Degree099.Part007
import SphericalDesigns.Orbits.Finite.Degree099.Part008
import SphericalDesigns.Orbits.Finite.Degree099.Part009
import SphericalDesigns.Orbits.Finite.Degree099.Part010
import SphericalDesigns.Orbits.Finite.Degree099.Part011
import SphericalDesigns.Orbits.Finite.Degree099.Part012
import SphericalDesigns.Orbits.Finite.Degree099.Part013
import SphericalDesigns.Orbits.Finite.Degree099.Part014

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 99 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows7) (Fast.combine rows14 (Fast.combine rows21 rows28))) (Fast.combine (Fast.combine rows35 rows42) (Fast.combine rows49 (Fast.combine rows56 rows63)))) (Fast.combine (Fast.combine (Fast.combine rows70 rows77) (Fast.combine rows84 (Fast.combine rows91 rows94))) (Fast.combine (Fast.combine rows101 (Fast.combine rows108 rows115)) (Fast.combine rows122 (Fast.combine rows129 rows134))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows141 rows148) (Fast.combine rows155 (Fast.combine rows162 rows169))) (Fast.combine (Fast.combine rows176 (Fast.combine rows183 rows190)) (Fast.combine rows197 (Fast.combine rows199 rows206)))) (Fast.combine (Fast.combine (Fast.combine rows213 rows220) (Fast.combine rows224 (Fast.combine rows231 rows238))) (Fast.combine (Fast.combine rows244 (Fast.combine rows251 rows258)) (Fast.combine rows259 (Fast.combine rows266 rows269))))))

end SphericalDesigns.Orbits.Degree099
