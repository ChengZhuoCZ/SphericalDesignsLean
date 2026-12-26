import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows348 : Fast.Chunk cfg 348 1 :=
  Fast.Band.valid (r:=2) (k:=71) (s:=1) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 1 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=1) (by decide +kernel)
theorem rows350 : Fast.Chunk cfg 350 1 :=
  Fast.Band.valid (r:=2) (k:=73) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
