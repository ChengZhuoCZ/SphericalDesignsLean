import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows497 : Fast.Chunk cfg 497 3 :=
  Fast.Band.valid (r:=15) (k:=6) (s:=2) (by decide +kernel)
theorem rows500 : Fast.Chunk cfg 500 3 :=
  Fast.Band.valid (r:=15) (k:=12) (s:=2) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 3 :=
  Fast.Band.valid (r:=15) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
