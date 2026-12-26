import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows664 : Fast.Chunk cfg 664 2 :=
  Fast.Band.valid (r:=9) (k:=26) (s:=1) (by decide +kernel)
theorem rows666 : Fast.Chunk cfg 666 2 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=1) (by decide +kernel)
theorem rows668 : Fast.Chunk cfg 668 1 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
