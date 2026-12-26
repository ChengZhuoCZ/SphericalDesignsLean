import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows470 : Fast.Chunk cfg 470 3 :=
  Fast.Band.valid (r:=6) (k:=33) (s:=1) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 3 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=1) (by decide +kernel)
theorem rows476 : Fast.Chunk cfg 476 3 :=
  Fast.Band.valid (r:=6) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
