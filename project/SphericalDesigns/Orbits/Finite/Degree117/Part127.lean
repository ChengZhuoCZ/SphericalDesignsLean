import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows381 : Fast.Chunk cfg 381 1 :=
  Fast.Band.valid (r:=7) (k:=22) (s:=2) (by decide +kernel)
theorem rows382 : Fast.Chunk cfg 382 1 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)
theorem rows383 : Fast.Chunk cfg 383 1 :=
  Fast.Band.valid (r:=7) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
