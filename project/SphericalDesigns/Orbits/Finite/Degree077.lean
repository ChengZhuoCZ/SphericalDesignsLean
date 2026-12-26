import SphericalDesigns.Orbits.Finite.Degree077.Part000
import SphericalDesigns.Orbits.Finite.Degree077.Part001
import SphericalDesigns.Orbits.Finite.Degree077.Part002
import SphericalDesigns.Orbits.Finite.Degree077.Part003
import SphericalDesigns.Orbits.Finite.Degree077.Part004
import SphericalDesigns.Orbits.Finite.Degree077.Part005
import SphericalDesigns.Orbits.Finite.Degree077.Part006
import SphericalDesigns.Orbits.Finite.Degree077.Part007
import SphericalDesigns.Orbits.Finite.Degree077.Part008
import SphericalDesigns.Orbits.Finite.Degree077.Part009
import SphericalDesigns.Orbits.Finite.Degree077.Part010
import SphericalDesigns.Orbits.Finite.Degree077.Part011

namespace SphericalDesigns.Orbits.Degree077
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 77 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows9) (Fast.combine rows18 rows27)) (Fast.combine (Fast.combine rows36 rows38) (Fast.combine rows47 rows56))) (Fast.combine (Fast.combine (Fast.combine rows65 rows74) (Fast.combine rows83 rows92)) (Fast.combine (Fast.combine rows101 rows107) (Fast.combine rows116 (Fast.combine rows125 rows134))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows137 rows146) (Fast.combine rows155 rows164)) (Fast.combine (Fast.combine rows173 rows182) (Fast.combine rows188 (Fast.combine rows197 rows206)))) (Fast.combine (Fast.combine (Fast.combine rows209 rows218) (Fast.combine rows227 rows236)) (Fast.combine (Fast.combine rows242 rows251) (Fast.combine rows254 (Fast.combine rows263 rows269))))))

end SphericalDesigns.Orbits.Degree077
