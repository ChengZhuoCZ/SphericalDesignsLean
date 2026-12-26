import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows575 : Fast.Chunk cfg 575 2 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
