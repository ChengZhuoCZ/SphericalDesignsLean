import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows277 : Fast.Chunk cfg 277 4 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=2) (by decide +kernel)
theorem rows281 : Fast.Chunk cfg 281 4 :=
  Fast.Band.valid (r:=5) (k:=64) (s:=2) (by decide +kernel)
theorem rows285 : Fast.Chunk cfg 285 2 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
