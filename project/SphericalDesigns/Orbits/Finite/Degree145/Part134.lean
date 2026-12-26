import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows402 : Fast.Chunk cfg 402 1 :=
  Fast.Band.valid (r:=5) (k:=116) (s:=2) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 1 :=
  Fast.Band.valid (r:=5) (k:=118) (s:=2) (by decide +kernel)
theorem rows404 : Fast.Chunk cfg 404 1 :=
  Fast.Band.valid (r:=5) (k:=120) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
