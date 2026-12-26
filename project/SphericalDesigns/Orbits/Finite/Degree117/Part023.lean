import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows69 : Fast.Chunk cfg 69 1 :=
  Fast.Band.valid (r:=1) (k:=22) (s:=2) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 1 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)
theorem rows71 : Fast.Chunk cfg 71 1 :=
  Fast.Band.valid (r:=1) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
