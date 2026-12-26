import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows233 : Fast.Chunk cfg 233 2 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 2 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows237 : Fast.Chunk cfg 237 2 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
