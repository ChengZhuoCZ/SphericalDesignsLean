import SphericalDesigns.Orbits.Finite.Degree101.Part000
import SphericalDesigns.Orbits.Finite.Degree101.Part001
import SphericalDesigns.Orbits.Finite.Degree101.Part002
import SphericalDesigns.Orbits.Finite.Degree101.Part003
import SphericalDesigns.Orbits.Finite.Degree101.Part004
import SphericalDesigns.Orbits.Finite.Degree101.Part005
import SphericalDesigns.Orbits.Finite.Degree101.Part006
import SphericalDesigns.Orbits.Finite.Degree101.Part007
import SphericalDesigns.Orbits.Finite.Degree101.Part008
import SphericalDesigns.Orbits.Finite.Degree101.Part009
import SphericalDesigns.Orbits.Finite.Degree101.Part010
import SphericalDesigns.Orbits.Finite.Degree101.Part011

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 101 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows8) (Fast.combine rows16 rows24)) (Fast.combine (Fast.combine rows32 rows40) (Fast.combine rows48 rows50))) (Fast.combine (Fast.combine (Fast.combine rows58 rows66) (Fast.combine rows74 rows82)) (Fast.combine (Fast.combine rows90 rows95) (Fast.combine rows103 (Fast.combine rows111 rows119))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows127 rows134) (Fast.combine rows142 rows150)) (Fast.combine (Fast.combine rows158 rows166) (Fast.combine rows167 (Fast.combine rows175 rows183)))) (Fast.combine (Fast.combine (Fast.combine rows191 rows194) (Fast.combine rows202 rows210)) (Fast.combine (Fast.combine rows215 rows223) (Fast.combine rows230 (Fast.combine rows238 rows239))))))

end SphericalDesigns.Orbits.Degree101
