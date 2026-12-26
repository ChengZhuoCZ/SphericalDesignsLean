import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows657 : Fast.Chunk cfg 657 1 :=
  Fast.Band.valid (r:=5) (k:=13) (s:=1) (by decide +kernel)
theorem rows658 : Fast.Chunk cfg 658 1 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)
theorem rows659 : Fast.Chunk cfg 659 1 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
