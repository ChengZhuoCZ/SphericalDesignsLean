import SphericalDesigns.Orbits.Finite.Degree089.Part000
import SphericalDesigns.Orbits.Finite.Degree089.Part001
import SphericalDesigns.Orbits.Finite.Degree089.Part002
import SphericalDesigns.Orbits.Finite.Degree089.Part003
import SphericalDesigns.Orbits.Finite.Degree089.Part004
import SphericalDesigns.Orbits.Finite.Degree089.Part005
import SphericalDesigns.Orbits.Finite.Degree089.Part006
import SphericalDesigns.Orbits.Finite.Degree089.Part007
import SphericalDesigns.Orbits.Finite.Degree089.Part008

namespace SphericalDesigns.Orbits.Degree089
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 89 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 (Fast.combine rows10 rows20)) (Fast.combine rows30 (Fast.combine rows40 rows44))) (Fast.combine (Fast.combine rows54 (Fast.combine rows64 rows74)) (Fast.combine rows84 (Fast.combine rows94 rows104)))) (Fast.combine (Fast.combine (Fast.combine rows114 (Fast.combine rows119 rows129)) (Fast.combine rows139 (Fast.combine rows149 rows159))) (Fast.combine (Fast.combine rows169 (Fast.combine rows174 rows184)) (Fast.combine (Fast.combine rows194 rows204) (Fast.combine rows209 rows219)))))

end SphericalDesigns.Orbits.Degree089
