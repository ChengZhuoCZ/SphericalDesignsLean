import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows497 : Fast.Chunk cfg 497 2 :=
  Fast.Band.valid (r:=9) (k:=60) (s:=2) (by decide +kernel)
theorem rows499 : Fast.Chunk cfg 499 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows501 : Fast.Chunk cfg 501 2 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
