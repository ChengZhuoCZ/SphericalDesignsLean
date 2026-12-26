import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows344 : Fast.Chunk cfg 344 3 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=2) (by decide +kernel)
theorem rows347 : Fast.Chunk cfg 347 2 :=
  Fast.Band.valid (r:=6) (k:=66) (s:=2) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 3 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
