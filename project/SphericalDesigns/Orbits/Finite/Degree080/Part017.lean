import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows335 : Fast.Chunk cfg 335 7 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)
theorem rows342 : Fast.Chunk cfg 342 7 :=
  Fast.Band.valid (r:=6) (k:=7) (s:=1) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 7 :=
  Fast.Band.valid (r:=6) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080
