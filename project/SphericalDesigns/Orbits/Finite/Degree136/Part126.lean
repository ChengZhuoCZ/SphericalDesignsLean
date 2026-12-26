import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows378 : Fast.Chunk cfg 378 1 :=
  Fast.Band.valid (r:=2) (k:=113) (s:=1) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 1 :=
  Fast.Band.valid (r:=2) (k:=114) (s:=1) (by decide +kernel)
theorem rows380 : Fast.Chunk cfg 380 1 :=
  Fast.Band.valid (r:=2) (k:=115) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
