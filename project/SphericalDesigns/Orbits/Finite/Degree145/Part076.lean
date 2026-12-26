import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows228 : Fast.Chunk cfg 228 1 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=2) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 1 :=
  Fast.Band.valid (r:=3) (k:=34) (s:=2) (by decide +kernel)
theorem rows230 : Fast.Chunk cfg 230 1 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
