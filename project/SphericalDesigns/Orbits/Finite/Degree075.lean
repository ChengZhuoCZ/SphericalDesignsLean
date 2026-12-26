import SphericalDesigns.Orbits.Finite.Degree075.Part000
import SphericalDesigns.Orbits.Finite.Degree075.Part001
import SphericalDesigns.Orbits.Finite.Degree075.Part002
import SphericalDesigns.Orbits.Finite.Degree075.Part003
import SphericalDesigns.Orbits.Finite.Degree075.Part004
import SphericalDesigns.Orbits.Finite.Degree075.Part005
import SphericalDesigns.Orbits.Finite.Degree075.Part006

namespace SphericalDesigns.Orbits.Degree075
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 75 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows14) (Fast.combine rows28 rows37)) (Fast.combine (Fast.combine rows51 rows65) (Fast.combine rows71 (Fast.combine rows85 rows99)))) (Fast.combine (Fast.combine (Fast.combine rows101 rows115) (Fast.combine rows127 (Fast.combine rows141 rows149))) (Fast.combine (Fast.combine rows163 rows167) (Fast.combine rows181 (Fast.combine rows191 rows197)))))

end SphericalDesigns.Orbits.Degree075
