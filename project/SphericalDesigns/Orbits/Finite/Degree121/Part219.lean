import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows657 : Fast.Chunk cfg 657 1 :=
  Fast.Band.valid (r:=13) (k:=42) (s:=2) (by decide +kernel)
theorem rows658 : Fast.Chunk cfg 658 1 :=
  Fast.Band.valid (r:=13) (k:=44) (s:=2) (by decide +kernel)
theorem rows659 : Fast.Chunk cfg 659 1 :=
  Fast.Band.valid (r:=13) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
