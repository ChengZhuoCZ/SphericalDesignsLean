import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows125 : Fast.Chunk cfg 125 3 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=2) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 3 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=2) (by decide +kernel)
theorem rows131 : Fast.Chunk cfg 131 3 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
