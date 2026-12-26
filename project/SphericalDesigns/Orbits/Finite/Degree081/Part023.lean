import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows329 : Fast.Chunk cfg 329 5 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=2) (by decide +kernel)
theorem rows334 : Fast.Chunk cfg 334 5 :=
  Fast.Band.valid (r:=10) (k:=30) (s:=2) (by decide +kernel)
theorem rows339 : Fast.Chunk cfg 339 1 :=
  Fast.Band.valid (r:=10) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
