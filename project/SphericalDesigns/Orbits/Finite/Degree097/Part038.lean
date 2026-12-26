import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows335 : Fast.Chunk cfg 335 3 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 3 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=2) (by decide +kernel)
theorem rows341 : Fast.Chunk cfg 341 3 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
