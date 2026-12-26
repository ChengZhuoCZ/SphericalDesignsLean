import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows471 : Fast.Chunk cfg 471 2 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=1) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 2 :=
  Fast.Band.valid (r:=4) (k:=58) (s:=1) (by decide +kernel)
theorem rows475 : Fast.Chunk cfg 475 2 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
