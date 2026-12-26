import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows777 : Fast.Chunk cfg 777 1 :=
  Fast.Band.valid (r:=18) (k:=44) (s:=2) (by decide +kernel)
theorem rows778 : Fast.Chunk cfg 778 1 :=
  Fast.Band.valid (r:=19) (k:=0) (s:=2) (by decide +kernel)
theorem rows779 : Fast.Chunk cfg 779 1 :=
  Fast.Band.valid (r:=19) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
