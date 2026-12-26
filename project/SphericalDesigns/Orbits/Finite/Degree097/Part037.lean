import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows327 : Fast.Chunk cfg 327 3 :=
  Fast.Band.valid (r:=7) (k:=54) (s:=2) (by decide +kernel)
theorem rows330 : Fast.Chunk cfg 330 3 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)
theorem rows333 : Fast.Chunk cfg 333 2 :=
  Fast.Band.valid (r:=7) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
