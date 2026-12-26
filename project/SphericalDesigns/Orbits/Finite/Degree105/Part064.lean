import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows377 : Fast.Chunk cfg 377 2 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 2 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)
theorem rows381 : Fast.Chunk cfg 381 2 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
