import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows564 : Fast.Chunk cfg 564 1 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=1) (by decide +kernel)
theorem rows565 : Fast.Chunk cfg 565 1 :=
  Fast.Band.valid (r:=5) (k:=21) (s:=1) (by decide +kernel)
theorem rows566 : Fast.Chunk cfg 566 1 :=
  Fast.Band.valid (r:=5) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
