import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows379 : Fast.Chunk cfg 379 3 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)
theorem rows382 : Fast.Chunk cfg 382 1 :=
  Fast.Band.valid (r:=7) (k:=66) (s:=2) (by decide +kernel)
theorem rows383 : Fast.Chunk cfg 383 3 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
