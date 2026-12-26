import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows377 : Fast.Chunk cfg 377 3 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=2) (by decide +kernel)
theorem rows380 : Fast.Chunk cfg 380 3 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=2) (by decide +kernel)
theorem rows383 : Fast.Chunk cfg 383 3 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
