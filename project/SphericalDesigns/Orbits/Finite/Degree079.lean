import SphericalDesigns.Orbits.Finite.Degree079.Part000
import SphericalDesigns.Orbits.Finite.Degree079.Part001
import SphericalDesigns.Orbits.Finite.Degree079.Part002
import SphericalDesigns.Orbits.Finite.Degree079.Part003
import SphericalDesigns.Orbits.Finite.Degree079.Part004
import SphericalDesigns.Orbits.Finite.Degree079.Part005

namespace SphericalDesigns.Orbits.Degree079
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 79 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows14) (Fast.combine rows28 rows39)) (Fast.combine (Fast.combine rows53 rows67) (Fast.combine rows74 rows88))) (Fast.combine (Fast.combine (Fast.combine rows102 rows104) (Fast.combine rows118 rows129)) (Fast.combine (Fast.combine rows143 rows149) (Fast.combine rows163 (Fast.combine rows164 rows174)))))

end SphericalDesigns.Orbits.Degree079
