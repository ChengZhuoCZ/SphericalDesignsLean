import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows229 : Fast.Chunk cfg 229 3 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=2) (by decide +kernel)
theorem rows232 : Fast.Chunk cfg 232 3 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 3 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
