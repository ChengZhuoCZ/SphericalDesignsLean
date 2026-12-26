import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows490 : Fast.Chunk cfg 490 3 :=
  Fast.Band.valid (r:=14) (k:=30) (s:=2) (by decide +kernel)
theorem rows493 : Fast.Chunk cfg 493 1 :=
  Fast.Band.valid (r:=14) (k:=36) (s:=2) (by decide +kernel)
theorem rows494 : Fast.Chunk cfg 494 3 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
