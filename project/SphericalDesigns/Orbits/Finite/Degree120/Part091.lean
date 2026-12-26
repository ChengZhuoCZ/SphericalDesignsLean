import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows542 : Fast.Chunk cfg 542 2 :=
  Fast.Band.valid (r:=5) (k:=38) (s:=1) (by decide +kernel)
theorem rows544 : Fast.Chunk cfg 544 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=1) (by decide +kernel)
theorem rows546 : Fast.Chunk cfg 546 2 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
