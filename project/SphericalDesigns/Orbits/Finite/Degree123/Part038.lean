import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows335 : Fast.Chunk cfg 335 3 :=
  Fast.Band.valid (r:=6) (k:=48) (s:=2) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 3 :=
  Fast.Band.valid (r:=6) (k:=54) (s:=2) (by decide +kernel)
theorem rows341 : Fast.Chunk cfg 341 3 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
