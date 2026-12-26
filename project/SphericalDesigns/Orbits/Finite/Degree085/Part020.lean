import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows283 : Fast.Chunk cfg 283 4 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=2) (by decide +kernel)
theorem rows287 : Fast.Chunk cfg 287 5 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows292 : Fast.Chunk cfg 292 5 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
