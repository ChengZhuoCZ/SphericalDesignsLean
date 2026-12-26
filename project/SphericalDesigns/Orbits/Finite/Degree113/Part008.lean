import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows71 : Fast.Chunk cfg 71 3 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=2) (by decide +kernel)
theorem rows74 : Fast.Chunk cfg 74 3 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)
theorem rows77 : Fast.Chunk cfg 77 3 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
