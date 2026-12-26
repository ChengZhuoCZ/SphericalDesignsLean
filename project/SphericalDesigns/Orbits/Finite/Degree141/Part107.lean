import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows321 : Fast.Chunk cfg 321 1 :=
  Fast.Band.valid (r:=4) (k:=100) (s:=2) (by decide +kernel)
theorem rows322 : Fast.Chunk cfg 322 1 :=
  Fast.Band.valid (r:=4) (k:=102) (s:=2) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 1 :=
  Fast.Band.valid (r:=4) (k:=104) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
