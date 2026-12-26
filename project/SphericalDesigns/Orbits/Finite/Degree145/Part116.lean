import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows348 : Fast.Chunk cfg 348 1 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 1 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=2) (by decide +kernel)
theorem rows350 : Fast.Chunk cfg 350 1 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
