import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows458 : Fast.Chunk cfg 458 3 :=
  Fast.Band.valid (r:=12) (k:=6) (s:=2) (by decide +kernel)
theorem rows461 : Fast.Chunk cfg 461 3 :=
  Fast.Band.valid (r:=12) (k:=12) (s:=2) (by decide +kernel)
theorem rows464 : Fast.Chunk cfg 464 3 :=
  Fast.Band.valid (r:=12) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
