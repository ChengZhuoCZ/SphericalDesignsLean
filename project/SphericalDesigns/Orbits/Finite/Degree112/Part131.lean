import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows777 : Fast.Chunk cfg 777 2 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)
theorem rows779 : Fast.Chunk cfg 779 2 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=1) (by decide +kernel)
theorem rows781 : Fast.Chunk cfg 781 2 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
