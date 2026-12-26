import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows565 : Fast.Chunk cfg 565 1 :=
  Fast.Band.valid (r:=20) (k:=12) (s:=2) (by decide +kernel)
theorem rows566 : Fast.Chunk cfg 566 3 :=
  Fast.Band.valid (r:=21) (k:=0) (s:=2) (by decide +kernel)
theorem rows569 : Fast.Chunk cfg 569 2 :=
  Fast.Band.valid (r:=21) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
