import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows381 : Fast.Chunk cfg 381 1 :=
  Fast.Band.valid (r:=3) (k:=31) (s:=1) (by decide +kernel)
theorem rows382 : Fast.Chunk cfg 382 1 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=1) (by decide +kernel)
theorem rows383 : Fast.Chunk cfg 383 1 :=
  Fast.Band.valid (r:=3) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
