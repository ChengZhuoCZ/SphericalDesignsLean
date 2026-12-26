import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows377 : Fast.Chunk cfg 377 2 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=2) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 2 :=
  Fast.Band.valid (r:=6) (k:=64) (s:=2) (by decide +kernel)
theorem rows381 : Fast.Chunk cfg 381 2 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
