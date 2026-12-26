import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows448 : Fast.Chunk cfg 448 3 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=2) (by decide +kernel)
theorem rows451 : Fast.Chunk cfg 451 3 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=2) (by decide +kernel)
theorem rows454 : Fast.Chunk cfg 454 3 :=
  Fast.Band.valid (r:=10) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
