import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows777 : Fast.Chunk cfg 777 2 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=1) (by decide +kernel)
theorem rows779 : Fast.Chunk cfg 779 1 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=1) (by decide +kernel)
theorem rows780 : Fast.Chunk cfg 780 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
