import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows471 : Fast.Chunk cfg 471 2 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 2 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=2) (by decide +kernel)
theorem rows475 : Fast.Chunk cfg 475 2 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
