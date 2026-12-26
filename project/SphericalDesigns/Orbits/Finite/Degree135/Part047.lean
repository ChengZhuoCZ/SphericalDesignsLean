import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows281 : Fast.Chunk cfg 281 2 :=
  Fast.Band.valid (r:=4) (k:=68) (s:=2) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 2 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=2) (by decide +kernel)
theorem rows285 : Fast.Chunk cfg 285 2 :=
  Fast.Band.valid (r:=4) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
