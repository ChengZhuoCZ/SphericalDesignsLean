import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows471 : Fast.Chunk cfg 471 1 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)
theorem rows472 : Fast.Chunk cfg 472 1 :=
  Fast.Band.valid (r:=4) (k:=21) (s:=1) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 1 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
