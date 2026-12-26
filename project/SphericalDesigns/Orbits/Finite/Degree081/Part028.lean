import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows396 : Fast.Chunk cfg 396 5 :=
  Fast.Band.valid (r:=14) (k:=10) (s:=2) (by decide +kernel)
theorem rows401 : Fast.Chunk cfg 401 3 :=
  Fast.Band.valid (r:=14) (k:=20) (s:=2) (by decide +kernel)
theorem rows404 : Fast.Chunk cfg 404 5 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
