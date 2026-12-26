import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows777 : Fast.Chunk cfg 777 1 :=
  Fast.Band.valid (r:=6) (k:=76) (s:=1) (by decide +kernel)
theorem rows778 : Fast.Chunk cfg 778 1 :=
  Fast.Band.valid (r:=6) (k:=77) (s:=1) (by decide +kernel)
theorem rows779 : Fast.Chunk cfg 779 1 :=
  Fast.Band.valid (r:=6) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
