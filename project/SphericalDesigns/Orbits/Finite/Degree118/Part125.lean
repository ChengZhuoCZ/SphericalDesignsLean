import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows741 : Fast.Chunk cfg 741 2 :=
  Fast.Band.valid (r:=10) (k:=2) (s:=1) (by decide +kernel)
theorem rows743 : Fast.Chunk cfg 743 2 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=1) (by decide +kernel)
theorem rows745 : Fast.Chunk cfg 745 2 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
