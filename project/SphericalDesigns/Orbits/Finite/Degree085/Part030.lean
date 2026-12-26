import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows419 : Fast.Chunk cfg 419 5 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=2) (by decide +kernel)
theorem rows424 : Fast.Chunk cfg 424 5 :=
  Fast.Band.valid (r:=14) (k:=10) (s:=2) (by decide +kernel)
theorem rows429 : Fast.Chunk cfg 429 5 :=
  Fast.Band.valid (r:=14) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
