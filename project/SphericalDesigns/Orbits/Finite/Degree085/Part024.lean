import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows339 : Fast.Chunk cfg 339 5 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 5 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=2) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 5 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
