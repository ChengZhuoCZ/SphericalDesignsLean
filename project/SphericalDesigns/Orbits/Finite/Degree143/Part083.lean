import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows497 : Fast.Chunk cfg 497 2 :=
  Fast.Band.valid (r:=8) (k:=68) (s:=2) (by decide +kernel)
theorem rows499 : Fast.Chunk cfg 499 2 :=
  Fast.Band.valid (r:=8) (k:=72) (s:=2) (by decide +kernel)
theorem rows501 : Fast.Chunk cfg 501 2 :=
  Fast.Band.valid (r:=8) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
