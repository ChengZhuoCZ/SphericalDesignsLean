import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows471 : Fast.Chunk cfg 471 1 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=2) (by decide +kernel)
theorem rows472 : Fast.Chunk cfg 472 1 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 1 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
