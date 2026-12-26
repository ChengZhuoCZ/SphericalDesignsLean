import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows253 : Fast.Chunk cfg 253 4 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)
theorem rows257 : Fast.Chunk cfg 257 4 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)
theorem rows261 : Fast.Chunk cfg 261 4 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
