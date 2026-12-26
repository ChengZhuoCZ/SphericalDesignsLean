import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows224 : Fast.Chunk cfg 224 3 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=2) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 3 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)
theorem rows230 : Fast.Chunk cfg 230 3 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
