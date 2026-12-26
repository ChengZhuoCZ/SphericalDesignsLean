import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows565 : Fast.Chunk cfg 565 1 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=1) (by decide +kernel)
theorem rows566 : Fast.Chunk cfg 566 2 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows568 : Fast.Chunk cfg 568 2 :=
  Fast.Band.valid (r:=7) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
