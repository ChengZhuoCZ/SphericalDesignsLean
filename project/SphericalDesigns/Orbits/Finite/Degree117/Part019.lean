import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows57 : Fast.Chunk cfg 57 1 :=
  Fast.Band.valid (r:=0) (k:=116) (s:=2) (by decide +kernel)
theorem rows58 : Fast.Chunk cfg 58 1 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows59 : Fast.Chunk cfg 59 1 :=
  Fast.Band.valid (r:=1) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
