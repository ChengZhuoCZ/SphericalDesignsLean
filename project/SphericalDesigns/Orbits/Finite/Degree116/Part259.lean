import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows777 : Fast.Chunk cfg 777 1 :=
  Fast.Band.valid (r:=9) (k:=13) (s:=1) (by decide +kernel)
theorem rows778 : Fast.Chunk cfg 778 1 :=
  Fast.Band.valid (r:=9) (k:=14) (s:=1) (by decide +kernel)
theorem rows779 : Fast.Chunk cfg 779 1 :=
  Fast.Band.valid (r:=9) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
