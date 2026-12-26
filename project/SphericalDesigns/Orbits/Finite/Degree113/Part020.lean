import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows179 : Fast.Chunk cfg 179 3 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 3 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=2) (by decide +kernel)
theorem rows185 : Fast.Chunk cfg 185 3 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
