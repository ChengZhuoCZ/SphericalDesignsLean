import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows389 : Fast.Chunk cfg 389 2 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 2 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=2) (by decide +kernel)
theorem rows393 : Fast.Chunk cfg 393 2 :=
  Fast.Band.valid (r:=7) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
