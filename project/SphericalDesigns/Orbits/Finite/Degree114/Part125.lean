import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows743 : Fast.Chunk cfg 743 2 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=1) (by decide +kernel)
theorem rows745 : Fast.Chunk cfg 745 1 :=
  Fast.Band.valid (r:=8) (k:=50) (s:=1) (by decide +kernel)
theorem rows746 : Fast.Chunk cfg 746 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
