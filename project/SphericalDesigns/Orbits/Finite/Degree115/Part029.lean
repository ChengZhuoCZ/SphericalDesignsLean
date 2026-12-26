import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows333 : Fast.Chunk cfg 333 4 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)
theorem rows337 : Fast.Chunk cfg 337 4 :=
  Fast.Band.valid (r:=7) (k:=32) (s:=2) (by decide +kernel)
theorem rows341 : Fast.Chunk cfg 341 4 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
