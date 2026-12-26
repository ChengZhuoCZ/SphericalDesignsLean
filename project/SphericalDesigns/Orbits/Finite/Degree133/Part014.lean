import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows42 : Fast.Chunk cfg 42 1 :=
  Fast.Band.valid (r:=0) (k:=86) (s:=2) (by decide +kernel)
theorem rows43 : Fast.Chunk cfg 43 1 :=
  Fast.Band.valid (r:=0) (k:=88) (s:=2) (by decide +kernel)
theorem rows44 : Fast.Chunk cfg 44 1 :=
  Fast.Band.valid (r:=0) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
