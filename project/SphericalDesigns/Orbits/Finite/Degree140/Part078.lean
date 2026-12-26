import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows234 : Fast.Chunk cfg 234 1 :=
  Fast.Band.valid (r:=1) (k:=94) (s:=1) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 1 :=
  Fast.Band.valid (r:=1) (k:=95) (s:=1) (by decide +kernel)
theorem rows236 : Fast.Chunk cfg 236 1 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
