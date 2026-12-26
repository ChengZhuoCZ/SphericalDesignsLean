import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows542 : Fast.Chunk cfg 542 2 :=
  Fast.Band.valid (r:=10) (k:=36) (s:=2) (by decide +kernel)
theorem rows544 : Fast.Chunk cfg 544 2 :=
  Fast.Band.valid (r:=10) (k:=40) (s:=2) (by decide +kernel)
theorem rows546 : Fast.Chunk cfg 546 2 :=
  Fast.Band.valid (r:=10) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
