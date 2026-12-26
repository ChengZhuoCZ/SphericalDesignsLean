import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows233 : Fast.Chunk cfg 233 2 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=1) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 2 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=1) (by decide +kernel)
theorem rows237 : Fast.Chunk cfg 237 2 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
