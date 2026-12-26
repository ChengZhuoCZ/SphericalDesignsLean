import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows515 : Fast.Chunk cfg 515 2 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=2) (by decide +kernel)
theorem rows517 : Fast.Chunk cfg 517 2 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=2) (by decide +kernel)
theorem rows519 : Fast.Chunk cfg 519 2 :=
  Fast.Band.valid (r:=11) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
