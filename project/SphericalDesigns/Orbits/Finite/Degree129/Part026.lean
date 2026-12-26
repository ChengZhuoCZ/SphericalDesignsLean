import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows229 : Fast.Chunk cfg 229 3 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows232 : Fast.Chunk cfg 232 3 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=2) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 3 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
