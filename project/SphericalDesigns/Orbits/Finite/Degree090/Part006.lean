import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows90 : Fast.Chunk cfg 90 5 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows95 : Fast.Chunk cfg 95 5 :=
  Fast.Band.valid (r:=1) (k:=5) (s:=1) (by decide +kernel)
theorem rows100 : Fast.Chunk cfg 100 5 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
