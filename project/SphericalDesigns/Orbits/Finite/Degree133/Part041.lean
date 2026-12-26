import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows123 : Fast.Chunk cfg 123 1 :=
  Fast.Band.valid (r:=1) (k:=114) (s:=2) (by decide +kernel)
theorem rows124 : Fast.Chunk cfg 124 1 :=
  Fast.Band.valid (r:=1) (k:=116) (s:=2) (by decide +kernel)
theorem rows125 : Fast.Chunk cfg 125 1 :=
  Fast.Band.valid (r:=1) (k:=118) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
