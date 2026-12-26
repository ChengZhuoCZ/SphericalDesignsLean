import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows347 : Fast.Chunk cfg 347 2 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 2 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=2) (by decide +kernel)
theorem rows351 : Fast.Chunk cfg 351 2 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
