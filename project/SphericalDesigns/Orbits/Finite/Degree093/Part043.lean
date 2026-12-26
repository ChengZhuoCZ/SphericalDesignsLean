import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows377 : Fast.Chunk cfg 377 2 :=
  Fast.Band.valid (r:=9) (k:=54) (s:=2) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 3 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows382 : Fast.Chunk cfg 382 3 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
