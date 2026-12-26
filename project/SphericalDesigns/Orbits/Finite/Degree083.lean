import SphericalDesigns.Orbits.Finite.Degree083.Part000
import SphericalDesigns.Orbits.Finite.Degree083.Part001
import SphericalDesigns.Orbits.Finite.Degree083.Part002
import SphericalDesigns.Orbits.Finite.Degree083.Part003
import SphericalDesigns.Orbits.Finite.Degree083.Part004
import SphericalDesigns.Orbits.Finite.Degree083.Part005
import SphericalDesigns.Orbits.Finite.Degree083.Part006
import SphericalDesigns.Orbits.Finite.Degree083.Part007
import SphericalDesigns.Orbits.Finite.Degree083.Part008
import SphericalDesigns.Orbits.Finite.Degree083.Part009

namespace SphericalDesigns.Orbits.Degree083
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 83 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 (Fast.combine rows10 rows20)) (Fast.combine (Fast.combine rows30 rows40) (Fast.combine rows41 rows51))) (Fast.combine (Fast.combine rows61 (Fast.combine rows71 rows79)) (Fast.combine (Fast.combine rows89 rows99) (Fast.combine rows109 rows113)))) (Fast.combine (Fast.combine (Fast.combine rows123 (Fast.combine rows133 rows143)) (Fast.combine (Fast.combine rows153 rows163) (Fast.combine rows169 rows179))) (Fast.combine (Fast.combine (Fast.combine rows189 rows191) (Fast.combine rows201 rows209)) (Fast.combine (Fast.combine rows219 rows223) (Fast.combine rows233 rows239)))))

end SphericalDesigns.Orbits.Degree083
