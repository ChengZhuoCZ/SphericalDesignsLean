import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows234 : Fast.Chunk cfg 234 1 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=1) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 1 :=
  Fast.Band.valid (r:=1) (k:=85) (s:=1) (by decide +kernel)
theorem rows236 : Fast.Chunk cfg 236 1 :=
  Fast.Band.valid (r:=1) (k:=86) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
