import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows387 : Fast.Chunk cfg 387 2 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=2) (by decide +kernel)
theorem rows389 : Fast.Chunk cfg 389 2 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 2 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
