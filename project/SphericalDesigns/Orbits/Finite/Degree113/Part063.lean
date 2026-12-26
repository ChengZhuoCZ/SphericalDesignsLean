import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows566 : Fast.Chunk cfg 566 3 :=
  Fast.Band.valid (r:=18) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
