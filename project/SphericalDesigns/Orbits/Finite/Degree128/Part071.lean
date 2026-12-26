import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows213 : Fast.Chunk cfg 213 1 :=
  Fast.Band.valid (r:=1) (k:=85) (s:=1) (by decide +kernel)
theorem rows214 : Fast.Chunk cfg 214 1 :=
  Fast.Band.valid (r:=1) (k:=86) (s:=1) (by decide +kernel)
theorem rows215 : Fast.Chunk cfg 215 1 :=
  Fast.Band.valid (r:=1) (k:=87) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
