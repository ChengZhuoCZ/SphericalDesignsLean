import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows332 : Fast.Chunk cfg 332 3 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 3 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 3 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
