import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows234 : Fast.Chunk cfg 234 1 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=2) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 1 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=2) (by decide +kernel)
theorem rows236 : Fast.Chunk cfg 236 1 :=
  Fast.Band.valid (r:=4) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
