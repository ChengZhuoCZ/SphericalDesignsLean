import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows377 : Fast.Chunk cfg 377 2 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 2 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=2) (by decide +kernel)
theorem rows381 : Fast.Chunk cfg 381 2 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
