import SphericalDesigns.Orbits.Finite.Degree087.Part000
import SphericalDesigns.Orbits.Finite.Degree087.Part001
import SphericalDesigns.Orbits.Finite.Degree087.Part002
import SphericalDesigns.Orbits.Finite.Degree087.Part003
import SphericalDesigns.Orbits.Finite.Degree087.Part004
import SphericalDesigns.Orbits.Finite.Degree087.Part005
import SphericalDesigns.Orbits.Finite.Degree087.Part006
import SphericalDesigns.Orbits.Finite.Degree087.Part007
import SphericalDesigns.Orbits.Finite.Degree087.Part008
import SphericalDesigns.Orbits.Finite.Degree087.Part009
import SphericalDesigns.Orbits.Finite.Degree087.Part010
import SphericalDesigns.Orbits.Finite.Degree087.Part011

namespace SphericalDesigns.Orbits.Degree087
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 87 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows9) (Fast.combine rows18 rows27)) (Fast.combine (Fast.combine rows36 rows43) (Fast.combine rows52 rows61))) (Fast.combine (Fast.combine (Fast.combine rows70 rows79) (Fast.combine rows83 rows92)) (Fast.combine (Fast.combine rows101 rows110) (Fast.combine rows119 (Fast.combine rows128 rows137))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows146 rows151) (Fast.combine rows160 rows169)) (Fast.combine (Fast.combine rows178 rows179) (Fast.combine rows188 rows197))) (Fast.combine (Fast.combine (Fast.combine rows203 rows212) (Fast.combine rows221 rows223)) (Fast.combine (Fast.combine rows232 rows239) (Fast.combine rows248 (Fast.combine rows251 rows259))))))

end SphericalDesigns.Orbits.Degree087
