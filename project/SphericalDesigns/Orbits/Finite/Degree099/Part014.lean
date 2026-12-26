import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows269 : Fast.Chunk cfg 269 5 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
