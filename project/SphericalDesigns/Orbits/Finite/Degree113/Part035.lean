import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows314 : Fast.Chunk cfg 314 3 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 3 :=
  Fast.Band.valid (r:=6) (k:=42) (s:=2) (by decide +kernel)
theorem rows320 : Fast.Chunk cfg 320 3 :=
  Fast.Band.valid (r:=6) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
