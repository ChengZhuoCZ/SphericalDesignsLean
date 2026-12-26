import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows666 : Fast.Chunk cfg 666 2 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=1) (by decide +kernel)
theorem rows668 : Fast.Chunk cfg 668 2 :=
  Fast.Band.valid (r:=7) (k:=46) (s:=1) (by decide +kernel)
theorem rows670 : Fast.Chunk cfg 670 2 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
