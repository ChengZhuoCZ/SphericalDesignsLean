import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows341 : Fast.Chunk cfg 341 3 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 3 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=2) (by decide +kernel)
theorem rows347 : Fast.Chunk cfg 347 3 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
