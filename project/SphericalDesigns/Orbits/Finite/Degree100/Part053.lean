import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows470 : Fast.Chunk cfg 470 3 :=
  Fast.Band.valid (r:=6) (k:=15) (s:=1) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 3 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=1) (by decide +kernel)
theorem rows476 : Fast.Chunk cfg 476 3 :=
  Fast.Band.valid (r:=6) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
