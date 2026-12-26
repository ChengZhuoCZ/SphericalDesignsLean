import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows228 : Fast.Chunk cfg 228 1 :=
  Fast.Band.valid (r:=1) (k:=98) (s:=1) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 1 :=
  Fast.Band.valid (r:=1) (k:=99) (s:=1) (by decide +kernel)
theorem rows230 : Fast.Chunk cfg 230 1 :=
  Fast.Band.valid (r:=1) (k:=100) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
