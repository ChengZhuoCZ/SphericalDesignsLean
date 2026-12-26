import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows666 : Fast.Chunk cfg 666 2 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=1) (by decide +kernel)
theorem rows668 : Fast.Chunk cfg 668 2 :=
  Fast.Band.valid (r:=7) (k:=32) (s:=1) (by decide +kernel)
theorem rows670 : Fast.Chunk cfg 670 2 :=
  Fast.Band.valid (r:=7) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
