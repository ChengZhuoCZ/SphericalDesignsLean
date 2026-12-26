import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows666 : Fast.Chunk cfg 666 1 :=
  Fast.Band.valid (r:=6) (k:=37) (s:=1) (by decide +kernel)
theorem rows667 : Fast.Chunk cfg 667 1 :=
  Fast.Band.valid (r:=6) (k:=38) (s:=1) (by decide +kernel)
theorem rows668 : Fast.Chunk cfg 668 1 :=
  Fast.Band.valid (r:=6) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
