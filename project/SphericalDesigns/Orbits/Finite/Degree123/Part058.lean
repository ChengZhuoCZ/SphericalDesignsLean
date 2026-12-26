import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows506 : Fast.Chunk cfg 506 3 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=2) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 2 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
